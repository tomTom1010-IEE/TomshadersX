Shader "Hidden/TomX/KKPackMasks" {
    Properties {
        _R ("Red", 2D) = "white" {}
        _G ("Green", 2D) = "white" {}
        _B ("Blue", 2D) = "white" {}
        _A ("Alpha", 2D) = "white" {}
    }
    SubShader {
        Pass {
            Cull Off ZWrite Off ZTest Always
            CGPROGRAM
            #pragma only_renderers d3d11
            #pragma target 3.0
            #pragma vertex vert_img
            #pragma fragment frag
            #include "UnityCG.cginc"
            sampler2D _R, _G, _B, _A;
            float4 frag(v2f_img i) : SV_Target {
                return float4(tex2D(_R,i.uv).r, tex2D(_G,i.uv).r,
                    tex2D(_B,i.uv).r, tex2D(_A,i.uv).r);
            }
            ENDCG
        }
    }
    Fallback Off
}
