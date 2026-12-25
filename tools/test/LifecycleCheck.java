import java.nio.file.*;
import java.util.*;
import net.minecraft.gametest.framework.*;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.*;
import net.minecraft.world.scores.*;
import net.minecraft.server.level.*;
import net.minecraft.network.protocol.game.*;
import net.minecraft.network.protocol.common.ClientboundShowDialogPacket;

public class LifecycleCheck {
    public static void main(String[] args) throws Exception {
        TestFunctionLoader.registerLoader(register -> register.accept(
            ResourceKey.create(Registries.TEST_FUNCTION, Identifier.parse("probe:regression")), LifecycleCheck::run));
        net.minecraft.gametest.Main.main(args);
    }

    static final Map<String,com.mojang.authlib.GameProfile> profiles = new HashMap<>();

    /** Commands run by the current suite and their time. */
    static long suiteCommands, suiteNanos;

    /** How often the current suite called each function (a macro call has a number after its name). */
    static final Map<String,Integer> calls = new TreeMap<>();

    /** What the players were sent since the last SUITE line: chat, action bar, sounds and particles. */
    static final List<String> sent = new ArrayList<>();

    static void record(String name, net.minecraft.network.protocol.Packet<?> packet) {
        if (packet instanceof ClientboundSystemChatPacket p) sent.add(name + " chat " + p.overlay() + " " + p.content());
        else if (packet instanceof ClientboundSetActionBarTextPacket p) sent.add(name + " bar " + p.text());
        else if (packet instanceof ClientboundSoundPacket p && p.getSound().getRegisteredName().endsWith(".ambient")) return;
        else if (packet instanceof ClientboundSoundPacket p) sent.add(name + " sound " + p.getSound().getRegisteredName() + " " + near(p.getX(), p.getY(), p.getZ()));
        else if (packet instanceof ClientboundLevelParticlesPacket p) sent.add(name + " particle " + net.minecraft.core.registries.BuiltInRegistries.PARTICLE_TYPE.getKey(p.particle().getType()).getPath() + " x" + p.count() + " " + near(p.x(), p.y(), p.z()));
        else if (packet instanceof ClientboundShowDialogPacket p) sent.add(name + " dialog " + p.dialog());
    }

    static String near(double x, double y, double z) {
        return String.format(Locale.ROOT, "%.2f %.2f %.2f", x, y, z);
    }

    static final List<String> ENTITY_KEYS = List.of("Tags", "data", "Pos", "Rotation", "Motion", "CustomName", "Item", "Items", "text",
        "block_state", "item", "equipment", "active_effects", "transformation", "Invisible");

    /** Empties what an earlier suite left (players, entities, scores, storages, random sequences) sets the game time and loads the pack again. */
    static void reset(net.minecraft.server.MinecraftServer server, net.minecraft.commands.CommandSourceStack source) {
        for (var player : List.copyOf(server.getPlayerList().getPlayers())) server.getPlayerList().remove(player);
        var saved = server.getWorldPath(net.minecraft.world.level.storage.LevelResource.PLAYER_DATA_DIR).toFile().listFiles();
        if (saved != null) for (var file : saved) file.delete();
        profiles.clear();
        for (var level : server.getAllLevels()) {
            var left = new ArrayList<net.minecraft.world.entity.Entity>();
            level.getAllEntities().forEach(left::add);
            left.forEach(net.minecraft.world.entity.Entity::discard);
        }
        server.getWorldData().overworldData().setGameTime(1_000_000);
        var board = server.getScoreboard();
        for (var holder : List.copyOf(board.getTrackedPlayers())) board.resetAllPlayerScores(holder);
        for (var objective : List.copyOf(board.getObjectives())) board.removeObjective(objective);
        for (var team : List.copyOf(board.getPlayerTeams())) board.removePlayerTeam(team);
        for (var id : server.getCommandStorage().keys().toList()) server.getCommandStorage().set(id, new net.minecraft.nbt.CompoundTag());
        server.getCommands().performPrefixedCommand(source, "random reset *");
        server.getCommands().performPrefixedCommand(source, "gamerule spawn_mobs false");
        server.getCommands().performPrefixedCommand(source, "weather clear");
        server.getCommands().performPrefixedCommand(source, "function #minecraft:load");
    }

    /** Writes the whole state (scores, storages, entities, messages) with UUIDs replaced, so two packs can be compared. */
    static void dump(net.minecraft.server.MinecraftServer server, String label) throws Exception {
        var ids = new HashMap<String,String>();
        var entities = new ArrayList<String>();
        for (var level : server.getAllLevels()) for (var entity : level.getAllEntities()) {
            var tags = new TreeSet<>(entity.entityTags());
            String type = net.minecraft.core.registries.BuiltInRegistries.ENTITY_TYPE.getKey(entity.getType()).getPath();
            String id = entity instanceof ServerPlayer p ? p.getScoreboardName() : "<" + type + tags + ">";
            ids.put(entity.getStringUUID(), id);
            int[] u = net.minecraft.core.UUIDUtil.uuidToIntArray(entity.getUUID());
            ids.put("[I;" + u[0] + "," + u[1] + "," + u[2] + "," + u[3] + "]", id);
        }
        for (var level : server.getAllLevels()) for (var entity : level.getAllEntities()) {
            var nbt = net.minecraft.advancements.predicates.NbtPredicate.getEntityTagToCompare(entity);
            var line = new StringBuilder("ENTITY " + level.dimension().identifier() + " " + ids.get(entity.getStringUUID()));
            boolean loose = entity instanceof net.minecraft.world.entity.item.ItemEntity || entity instanceof net.minecraft.world.entity.ExperienceOrb;
            for (String key : ENTITY_KEYS) {
                var value = nbt.get(key);
                if (value == null || loose && (key.equals("Pos") || key.equals("Motion") || key.equals("Rotation"))) continue;
                if (key.equals("Tags")) continue;
                line.append(' ').append(key).append('=').append(key.equals("Pos") ? near(entity.getX(), entity.getY(), entity.getZ()) : value.toString());
            }
            entities.add(line.toString());
        }
        var out = new ArrayList<String>();
        var board = server.getScoreboard();
        for (var objective : board.getObjectives()) for (var score : board.listPlayerScores(objective))
            out.add("SCORE " + objective.getName() + " " + score.owner() + "=" + score.value());
        var storage = server.getCommandStorage();
        for (var id : storage.keys().toList()) {
            var tag = storage.get(id);
            for (String key : tag.keySet()) out.add("STORAGE " + id + " " + key + "=" + tag.get(key));
        }
        out.addAll(entities);
        out.replaceAll(line -> plain(line, ids));
        Collections.sort(out);
        out.addAll(sent.stream().map(s -> "SENT " + s.replaceAll("@[0-9a-f]{5,8}", "")).toList());
        var path = Path.of(System.getProperty("dumps", "."), label + ".txt");
        Files.createDirectories(path.getParent());
        try (var writer = Files.newBufferedWriter(path)) {
            for (String line : out) {
                writer.write(plain(line, ids).replace("\n", "\\n"));
                writer.newLine();
            }
        }
        System.out.println("DUMP " + label + " " + out.size());
    }

    static String plain(String line, Map<String,String> ids) {
        line = UUID_TEXT.matcher(line).replaceAll(m -> java.util.regex.Matcher.quoteReplacement(ids.getOrDefault(m.group(), "<uuid>")));
        return UUID_INTS.matcher(line).replaceAll(m -> java.util.regex.Matcher.quoteReplacement(ids.getOrDefault(m.group(), "<uuid>")));
    }

    static final java.util.regex.Pattern UUID_TEXT = java.util.regex.Pattern.compile("[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}");
    static final java.util.regex.Pattern UUID_INTS = java.util.regex.Pattern.compile("\\[I;-?\\d+,-?\\d+,-?\\d+,-?\\d+\\]");

    /** Number of commands one command runs, nested functions included. */
    static int count(net.minecraft.server.MinecraftServer server, net.minecraft.commands.CommandSourceStack source, String line) throws Exception {
        int[] commands = {0};
        trace(server, source, line, () -> commands[0]++, net.minecraft.commands.CommandResultCallback.EMPTY);
        return commands[0];
    }

    static void trace(net.minecraft.server.MinecraftServer server, net.minecraft.commands.CommandSourceStack source, String line,
                      Runnable onCommand, net.minecraft.commands.CommandResultCallback callback) throws Exception {
        var chain = server.getCommands().parseBox().parse(line, net.minecraft.commands.ParseContext.of(source)).unpack();
        net.minecraft.commands.Commands.executeCommandInContext(source, context -> {
            context.tracer(new net.minecraft.commands.execution.TraceCallbacks() {
                public void onCommand(int depth, String command) { onCommand.run(); }
                public void onReturn(int depth, String command, int value) {}
                public void onError(String message) {}
                public void onCall(int depth, Identifier function, int size) { calls.merge(function.toString().replaceFirst("/-?[0-9]+$", ""), 1, Integer::sum); }
                public void close() {}
            });
            net.minecraft.commands.execution.ExecutionContext.queueInitialCommandExecution(context, line, chain, source, callback);
        });
    }

    static void run(GameTestHelper helper) {
        var errors = new ArrayList<String>();
        try {
            long tick = 0;
            var batches = new TreeMap<Long,List<String>>();
            for (String raw : Files.readAllLines(Path.of(System.getProperty("cases", "cases.txt")))) {
                String line = raw.strip();
                if (line.isEmpty() || line.startsWith("#")) continue;
                if (line.startsWith("WAIT ")) {
                    tick += Long.parseLong(line.substring(5));
                } else {
                    batches.computeIfAbsent(tick, ignored -> new ArrayList<>()).add(line);
                }
            }
            for (var batch : batches.entrySet()) {
                Runnable action = () -> execute(helper, batch.getValue(), errors);
                if (batch.getKey() == 0) action.run();
                else helper.runAtTickTime(batch.getKey(), action);
            }
            helper.runAtTickTime(tick + 1, () -> {
                if (errors.isEmpty()) helper.succeed();
                else helper.fail(errors.size()+" failed: "+errors);
            });
        } catch(Exception e) {
            e.printStackTrace();
            helper.fail(e.toString());
        }
    }

    static void execute(GameTestHelper helper, List<String> lines, List<String> errors) {
        var level = helper.getLevel();
        var server = level.getServer();
        var source = server.createCommandSourceStack().withLevel(level);
        var board = level.getScoreboard();
        for (String line : lines) {
            try {
                if (line.startsWith("SUITE ")) {
                    System.out.println(line);
                    reset(server, source);
                    sent.clear();
                    suiteCommands = suiteNanos = 0;
                    calls.clear();
                } else if (line.startsWith("DUMP ")) {
                    System.out.println("LOAD commands=" + suiteCommands + " us=" + suiteNanos / 1000);
                    Files.write(Path.of(System.getProperty("dumps"), "../calls", line.substring(5) + ".txt"), calls.entrySet().stream().map(e -> e.getKey() + " " + e.getValue()).toList());
                    dump(server, line.substring(5));
                } else if (line.startsWith("COUNT ")) {
                    System.out.println("COUNT_PROBE " + count(server, source, line.substring(6)) + " " + line.substring(6));
                } else if (line.startsWith("CHUNK ")) {
                    String[] parts = line.split(" ");
                    if (parts.length != 4) throw new IllegalArgumentException("CHUNK dimension blockX blockZ");
                    var targetLevel = server.getLevel(ResourceKey.create(Registries.DIMENSION, Identifier.parse(parts[1])));
                    if (targetLevel == null) throw new IllegalStateException("Missing fixture dimension " + parts[1]);
                    int chunkX = Integer.parseInt(parts[2]) >> 4;
                    int chunkZ = Integer.parseInt(parts[3]) >> 4;
                    var loaded = targetLevel.getChunkSource().addTicketAndLoadWithRadius(
                        TicketType.FORCED, new net.minecraft.world.level.ChunkPos(chunkX, chunkZ), 2);
                    long deadline = System.nanoTime() + java.util.concurrent.TimeUnit.SECONDS.toNanos(20);
                    server.managedBlock(() -> loaded.isDone() || System.nanoTime() >= deadline);
                    if (!loaded.isDone()) throw new IllegalStateException("Fixture chunk load timed out " + line);
                    loaded.join();
                    System.out.println("FIXTURE loaded chunk " + line.substring(6) + " " + targetLevel.getChunk(chunkX, chunkZ).getFullStatus());
                } else if (line.startsWith("VISIBILITY ")) {
                    String[] parts = line.split(" ");
                    if (parts.length != 3) throw new IllegalArgumentException("VISIBILITY player root");
                    var player = server.getPlayerList().getPlayerByName(parts[1]);
                    var root = server.getAdvancements().tree().get(Identifier.parse(parts[2]));
                    if (player == null || root == null) throw new IllegalStateException("Missing visibility fixture " + line);
                    var visible = new net.minecraft.nbt.CompoundTag();
                    net.minecraft.server.advancements.AdvancementVisibilityEvaluator.evaluateVisibility(root,
                        node -> player.getAdvancements().getOrStartProgress(node.holder()).isDone(),
                        (node, value) -> {
                            visible.putBoolean(node.holder().id().toString(), value);
                            visible.putBoolean("done/" + node.holder().id(), player.getAdvancements().getOrStartProgress(node.holder()).isDone());
                        });
                    server.getCommandStorage().set(Identifier.parse("probe:visibility"), visible);
                    System.out.println("VISIBILITY " + visible);
                } else if (line.startsWith("LOGOUT ")) {
                    String name = line.substring(7);
                    var player = server.getPlayerList().getPlayerByName(name);
                    if (player == null) throw new IllegalStateException("Missing online player " + name);
                    server.getPlayerList().remove(player);
                    System.out.println("LIFECYCLE logout " + name);
                } else if (line.startsWith("PLAYER ") || line.startsWith("LOGIN ")) {
                    String name = line.substring(line.indexOf(' ') + 1);
                    var profile = profiles.computeIfAbsent(name, n -> new com.mojang.authlib.GameProfile(UUID.nameUUIDFromBytes(n.getBytes()), n));
                    var cookie = net.minecraft.server.network.CommonListenerCookie.createInitial(profile, false);
                    var player = new ServerPlayer(server, level, profile, cookie.clientInformation()) {
                        @Override public net.minecraft.world.level.GameType gameMode() {
                            return net.minecraft.world.level.GameType.CREATIVE;
                        }
                    };
                    var connection = new net.minecraft.network.Connection(net.minecraft.network.protocol.PacketFlow.SERVERBOUND) {
                        @Override public void send(net.minecraft.network.protocol.Packet<?> packet, io.netty.channel.ChannelFutureListener listener, boolean flush) {
                            record(name, packet);
                            super.send(packet, listener, flush);
                        }
                    };
                    new io.netty.channel.embedded.EmbeddedChannel(connection);
                    server.getPlayerList().placeNewPlayer(connection, player, cookie);
                    player.setYRot(0);
                    player.setXRot(0);
                    player.addTag(name);
                    System.out.println("LIFECYCLE login " + name + " UUID " + profile.id());
                } else if (line.startsWith("MOTION ")) {
                    String[] parts = line.split(" ");
                    var player = server.getPlayerList().getPlayerByName(parts[1]);
                    if (player == null) throw new IllegalStateException("Missing online player " + parts[1]);
                    player.setDeltaMovement(Double.parseDouble(parts[2]), Double.parseDouble(parts[3]), Double.parseDouble(parts[4]));
                    player.fallDistance = Double.parseDouble(parts[5]);
                } else if (line.startsWith("JUMP ")) {
                    String name = line.substring(5);
                    var player = server.getPlayerList().getPlayerByName(name);
                    if (player == null) throw new IllegalStateException("Missing online player " + name);
                    player.jumpFromGround();
                } else if (line.startsWith("PROBE_MOTION ")) {
                    String name = line.substring(13);
                    var player = server.getPlayerList().getPlayerByName(name);
                    if (player == null) throw new IllegalStateException("Missing online player " + name);
                    System.out.println("MOTION_PROBE " + name + " velocity=" + player.getDeltaMovement() + " fallDistance=" + player.fallDistance + " onGround=" + player.onGround());
                } else if (line.startsWith("? invisible ") || line.startsWith("? absent ")) {
                    boolean requireAbsent = line.startsWith("? absent ");
                    String tag = line.substring(requireAbsent ? 9 : 12);
                    int found = 0;
                    boolean invisible = true;
                    for (var testLevel : server.getAllLevels()) for (var entity : testLevel.getAllEntities()) if (entity.entityTags().contains(tag)) {
                        found++;
                        invisible &= entity.isInvisible();
                        if (requireAbsent) System.out.println("LEFTOVER_PROBE " + entity.getType() + " pos=" + entity.position() + " alive=" + entity.isAlive() + (entity instanceof net.minecraft.world.entity.LivingEntity living ? " health=" + living.getHealth() + " deathTime=" + living.deathTime : ""));
                    }
                    boolean ok = requireAbsent ? found == 0 : found > 0 && invisible;
                    System.out.println("ASSERT " + (ok ? "PASS " : "FAIL ") + line.substring(2) + " found=" + found);
                    if (!ok) errors.add(line);
                } else if (line.startsWith("? motion ")) {
                    var words = line.substring(9).split(" ");
                    var player = server.getPlayerList().getPlayerByName(words[0]);
                    if (player == null) throw new IllegalStateException("Missing online player " + words[0]);
                    var expected = new net.minecraft.world.phys.Vec3(Double.parseDouble(words[1]), Double.parseDouble(words[2]), Double.parseDouble(words[3]));
                    boolean ok = player.getDeltaMovement().distanceTo(expected) < 0.000001 && player.fallDistance >= Double.parseDouble(words[4])-0.000001;
                    System.out.println("ASSERT " + (ok ? "PASS " : "FAIL ") + line.substring(2) + " actual=" + player.getDeltaMovement() + " fall=" + player.fallDistance + " pos=" + player.position());
                    if (!ok) errors.add(line);
                } else if (line.startsWith("TRACE ")) {
                    String traced = line.substring(6);
                    trace(server, source, traced, () -> {}, (success, value) -> System.out.println("COMMAND_PROBE result=" + value + " " + traced));
                } else if (line.startsWith("TIME ")) {
                    int sp = line.indexOf(' ', 5);
                    int n = Integer.parseInt(line.substring(5, sp));
                    String cmd = line.substring(sp + 1);
                    long t0 = System.nanoTime();
                    for (int i = 0; i < n; i++) server.getCommands().performPrefixedCommand(source, cmd);
                    System.out.println("TIME_PROBE n=" + n + " ns=" + (System.nanoTime() - t0) + " " + cmd);
                } else if (line.startsWith("SCORE ")) {
                    var words = line.substring(6).split(" ");
                    var value = board.getPlayerScoreInfo(ScoreHolder.forNameOnly(words[0]), board.getObjective(words[1]));
                    System.out.println("SCORE_PROBE " + words[0] + " " + words[1] + "=" + (value == null ? "missing" : value.value()));
                } else if (line.startsWith("? ")) {
                    String check = line.substring(2);
                    server.getCommands().performPrefixedCommand(source,
                        "scoreboard players set #assert test.temporary 0");
                    server.getCommands().performPrefixedCommand(source,
                        "execute store success score #assert test.temporary "+check);
                    var result = board.getPlayerScoreInfo(ScoreHolder.forNameOnly("#assert"),
                        board.getObjective("test.temporary"));
                    boolean ok = result != null && result.value() == 1;
                    System.out.println("ASSERT "+(ok ? "PASS " : "FAIL ")+check);
                    if (!ok) errors.add(check);
                } else {
                    long started = System.nanoTime();
                    try {
                        suiteCommands += count(server, source, line);
                    } catch (com.mojang.brigadier.exceptions.CommandSyntaxException e) {
                        server.getCommands().performPrefixedCommand(source, line);
                    }
                    suiteNanos += System.nanoTime() - started;
                }
            } catch(Exception e) {
                e.printStackTrace();
                errors.add(line+": "+e);
            }
        }
    }
}

