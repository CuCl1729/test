#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef AFFECTED_BY_FOG_AND_LIGHT
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#ifdef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 3) in ivec2 UV2;
#endif

#ifdef AFFECTED_BY_FOG_AND_LIGHT
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

#ifdef AFFECTED_BY_FOG_AND_LIGHT
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
#endif
    texCoord0 = UV0;

    // 自動生成: tools/icons/hud.cjs。HUD の文字(GUI のアクションバーの高さにあり、R が 0xE0〜0xEF の色の文字)を、色に書いた場所へ置き直す
#ifndef AFFECTED_BY_FOG_AND_LIGHT
    ivec3 hud = ivec3(round(Color.rgb * 255.0));
    if ((hud.r & 0xF0) == 0xE0 && ProjMat[2][3] == 0.0 && ProjMat[3][3] == 1.0) {
        vec2 gui = vec2(2.0 / ProjMat[0][0], -2.0 / ProjMat[1][1]);
        if (Position.y > gui.y - 100.0 && Position.y < gui.y - 40.0) {
            int kind = hud.r & 15;
            vec2 size = kind == 0 ? vec2(81.0, 9.0) : kind == 1 ? vec2(4.0, 6.0) : kind == 2 ? vec2(8.0, 8.0) : kind == 3 ? vec2(85.0, 13.0) : vec2(0.0);
            // 文字の画像は 256×256 の置き場にあり、UV は端から 0.01 ドット内側(左上は .01、右下は .99)。頂点の番号は描く単位の始まりがずれるので使えない
            vec2 off = step(0.5, fract(UV0 * 256.0));
            vec2 p = vec2(gui.x * 0.5 + float(hud.g - 128), gui.y - float(hud.b)) + off * size;
            gl_Position = ProjMat * ModelViewMat * vec4(p, Position.z, 1.0);
            vertexColor = vec4(1.0, 1.0, 1.0, Color.a);
        }
    }
#endif
}
