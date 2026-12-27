Shader "tom/SkinXTess"
{
	Properties
	{
		_MainTex ("Main Texture", 2D) = "white" {}
		_NormalMap ("Normal Map", 2D) = "bump" {}
		_NormalMapDetail ("Detail Normal Map", 2D) = "bump" {}
		_AlphaMask ("Alpha Mask", 2D) = "white" {}
		_RampTex ("Toon Ramp", 2D) = "white" {}
        [HideInInspector] _TomKKSurfaceR ("KK Surface Channels", 2D) = "white" {}
        [HideInInspector] _TomKKSkinR ("KK Skin Channels", 2D) = "white" {}
		_SpecularMask ("Specular Mask", 2D) = "white" {}
		_MetallicMap ("Metallic Map", 2D) = "white" {}
		_RoughnessMap ("Roughness Map", 2D) = "white" {}
		_OcclusionMap ("Occlusion Map", 2D) = "white" {}
		_ReflectionMask ("Reflection Mask", 2D) = "white" {}
		_MatCap ("MatCap", 2D) = "black" {}
		_EmissionMask ("Emission Mask", 2D) = "black" {}

		[Gamma] _BaseColor ("Base Color", Color) = (1,1,1,1)
		_Cutoff ("Alpha Cutoff", Range(0,1)) = 0.5
		[Enum(Off,0,Front,1,Back,2)] _CullOption ("Cull", Float) = 2
		_NormalMapScale ("Normal Scale", Range(0,2)) = 1
		_DetailNormalMapScale ("Detail Normal Scale", Range(0,2)) = 1

		[Gamma] _AmbientColor ("Ambient Color", Color) = (0.35,0.35,0.35,1)
		[Gamma] _ShadowColor ("Shadow Color", Color) = (0.65,0.65,0.7,1)
		_ShadowStrength ("Shadow Strength", Range(0,1)) = 1
		[MaterialToggle] _UseRamp ("Use Toon Ramp", Float) = 1
		[MaterialToggle] _UseRampForShadows ("Put Shadows Into Ramp", Float) = 0
		_ShadowRemapStrength ("Shadow Remap Strength", Range(0,1)) = 0
		_ShadowThreshold ("Shadow Threshold", Range(0,1)) = 0.5
		_ShadowSoftness ("Shadow Softness", Range(0.001,1)) = 0.2
		_ShadowOffsetFactor ("Shadow Offset Factor", Range(-4,4)) = 0
		_ShadowOffsetUnits ("Shadow Offset Units", Range(-4,4)) = 0
		_MainLightIntensity ("Main Light Intensity", Range(0,4)) = 1
		_AdditionalLightIntensity ("Additional Light Intensity", Range(0,4)) = 1
		_VertexLightIntensity ("Vertex Light Fill Intensity", Range(0,1)) = 0.5
		_LightProbeBlend ("Light Probe Blend", Range(0,1)) = 1
		_CustomSHVolumeBlend ("Custom SH Volume Blend", Range(0,1)) = 1
		_IndirectDiffuseIntensity ("Indirect Diffuse Intensity", Range(0,4)) = 0.25

		[Gamma] _SpecularColor ("Direct Specular Color", Color) = (1,1,1,1)
		_SpecularStrength ("Direct Specular Strength", Range(0,4)) = 0.5
		_SpecularShadowStrength ("Specular Shadow Strength", Range(0,1)) = 1
		_Metallic ("Metallic", Range(0,1)) = 0
		_Roughness ("Roughness", Range(0.04,1)) = 0.5
		_RoughnessBias ("Roughness Bias", Range(-1,1)) = 0
		_SpecularIOR ("Specular IOR", Range(1,2.5)) = 1.5
		_FresnelStrength ("Fresnel Strength", Range(0,2)) = 1
		_NormalHorizonFade ("Normal Horizon Fade", Range(0.001,0.25)) = 0.05
		_OcclusionStrength ("Occlusion Strength", Range(0,1)) = 1
		_SpecularOcclusionStrength ("Specular Occlusion Strength", Range(0,1)) = 1

		[Gamma] _RimColor ("Rim Color", Color) = (1,1,1,1)
		_RimStrength ("Rim Strength", Range(0,4)) = 0
		_RimShadowStrength ("Rim Shadow Strength", Range(0,1)) = 0

		[Enum(Off,0,MatCap,1,Environment,2,MatCapAndEnvironment,3)] _ReflectionMode ("Reflection Mode", Float) = 0
		_MatCapBlendMode ("MatCap Blend", Range(0,1)) = 1
		_MatCapIntensity ("MatCap Intensity", Range(0,2)) = 1
		_MatCapMip ("MatCap Mip", Range(0,8)) = 0
		_EnvironmentIntensity ("Environment Intensity", Range(0,4)) = 1
		_EnvironmentRoughness ("Environment Roughness", Range(0,1)) = 0.5
		[MaterialToggle] _UseMaterialRoughnessForEnvironment ("Use Material Roughness For Environment", Float) = 1
		_ReflectionShadowStrength ("Reflection Shadow Strength", Range(0,1)) = 0

		[MaterialToggle] _OutlineOn ("Outline", Float) = 0
		[Gamma] _OutlineColor ("Outline Color", Color) = (0,0,0,1)
		_OutlineWidth ("Outline Width", Range(0,8)) = 1
		[MaterialToggle] _OutlineScreenSpace ("Screen Space Outline", Float) = 1
		_OutlineDepthOffset ("Outline Depth Offset", Range(-1,1)) = 0

		[Gamma] _EmissionColor ("Emission Color", Color) = (1,1,1,1)
		_EmissionIntensity ("Emission Intensity", Range(0,10)) = 0

		[MaterialToggle] _UsePackedMaterialMap ("Use Packed Material Map", Float) = 0
		_MaterialMap ("Material Map (Metal/Rough/AO/Spec)", 2D) = "white" {}
		_LayerMask ("Layer Mask (Tone/Rim/MatCap/Environment)", 2D) = "white" {}
		_SecondaryRamp ("Secondary Tone Ramp", 2D) = "white" {}
		_OutlineWidthMask ("Outline Width Mask", 2D) = "white" {}
		_DiffuseEnergyBlend ("Physical Diffuse Suppression", Range(0,1)) = 0
		[Enum(Procedural,0,Texture,1)] _RampMode ("Toon Ramp Source", Float) = 0
		_ToonThreshold ("Toon Threshold", Range(0,1)) = 0.1
		_ToonSoftness ("Toon Softness", Range(0.001,1)) = 0.1
		_ToonShadeLevel ("Toon Shade Level", Range(0,1)) = 0.15
		_SecondaryToneStrength ("Secondary Tone Strength", Range(0,1)) = 0
		_IndirectToonBlend ("Indirect Tone Blend", Range(0,1)) = 0
		_IndirectToonThreshold ("Indirect Tone Threshold", Range(0,2)) = 0.4
		_IndirectToonSoftness ("Indirect Tone Softness", Range(0.001,1)) = 0.2
		_IndirectShadeLevel ("Indirect Shade Level", Range(0,1)) = 0.3
		_SpecularToonBlend ("Direct Specular Toon Blend", Range(0,1)) = 1
		_SpecularSize ("Direct Highlight Size", Range(0,1)) = 0.5
		_SpecularThreshold ("Direct Highlight Threshold", Range(0,1)) = 0.5
		_SpecularSoftness ("Direct Highlight Softness", Range(0.001,1)) = 0.15
		[IntRange] _SpecularBands ("Direct Highlight Bands (1 = Smooth)", Range(1,4)) = 1
		_SpecularAA ("Specular Anti Aliasing", Range(0,1)) = 0.5
		_EnvironmentToonBlend ("Environment Toon Blend", Range(0,1)) = 1
		_EnvironmentThreshold ("Environment Highlight Threshold", Range(0,1)) = 0.6
		_EnvironmentSoftness ("Environment Highlight Softness", Range(0.001,1)) = 0.2
		_EnvironmentExposure ("Environment Selection Exposure", Range(0.01,8)) = 1
		_EnvironmentColorWeight ("Environment Color Weight", Range(0,1)) = 0.5
		_EnvironmentBaseColorTint ("Environment Base Color Tint", Range(0,1)) = 0
		_EnvironmentFresnelStrength ("Environment Fresnel Strength", Range(0,2)) = 1
		[Gamma] _EnvironmentColor ("Environment Tint", Color) = (1,1,1,1)
		_RimWidth ("Rim Width", Range(0,1)) = 0.3
		_RimSoftness ("Rim Softness", Range(0.001,1)) = 0.2
		_RimLightInfluence ("Rim Main Light Influence", Range(0,1)) = 0
		[Enum(Geometry,0,MainNormal,1,CombinedNormal,2)] _MatCapNormalSource ("MatCap Normal Source", Float) = 2
		[MaterialToggle] _EmissionKeepCol ("Emission Keep Base Color", Float) = 0
		[Enum(MeshNormal,0,UV4ObjectSpace,1)] _OutlineNormalSource ("Outline Normal Source", Float) = 0
		[Enum(Final,0,Body,1,DirectSpecular,2,Environment,3,MatCap,4,Rim,5,Emission,6)] _DebugView ("Lighting Debug View", Float) = 0

		_ClearCoat ("Clearcoat Weight", Range(0,1)) = 0
		_ClearCoatRoughness ("Clearcoat Roughness", Range(0.04,1)) = 0.1
		_ClearCoatIOR ("Clearcoat IOR", Range(1,2.5)) = 1.5
		_ClearCoatMap ("Clearcoat Map (Weight/Roughness)", 2D) = "white" {}
		[Enum(Geometry,0,MainNormal,1,CombinedNormal,2,CoatNormal,3)] _ClearCoatNormalSource ("Clearcoat Normal Source", Float) = 0
		_ClearCoatNormalMap ("Clearcoat Normal Map", 2D) = "bump" {}
		_ClearCoatNormalScale ("Clearcoat Normal Scale", Range(0,2)) = 1
		_ClearCoatEnvironmentStrength ("Clearcoat Environment Strength", Range(0,2)) = 1
		_ClearCoatEnergyBlend ("Clearcoat Body Energy Blend", Range(0,1)) = 1
		[Enum(Off,0,Direct,1,Environment,2,Normal,3,Weight,4,BodyRetention,5)] _ClearCoatDebugView ("Clearcoat Debug View", Float) = 0

        _DetailMask ("KKS Detail (Highlight/Shade/Rim/Region)", 2D) = "black" {}
        _LineMask ("KKS Internal Lines (Line/Width/Shade)", 2D) = "black" {}
        _NormalMask ("KKS Face Art Mask (G)", 2D) = "black" {}
        _ColMask ("Extra Color Regions (RGB)", 2D) = "black" {}
        [Gamma] _Col0 ("Extra Base Tint", Color) = (1,1,1,1)
        [Gamma] _Col1 ("Extra R Tint", Color) = (1,1,1,1)
        [Gamma] _Col2 ("Extra G Tint", Color) = (1,1,1,1)
        [Gamma] _Col3 ("Extra B Tint", Color) = (1,1,1,1)
        _overtex1 ("KKS Overlay 1 (UV1)", 2D) = "black" {}
        _overtex2 ("KKS Overlay 2 (UV2)", 2D) = "black" {}
        _overtex3 ("KKS Overlay 3 (UV3)", 2D) = "black" {}
        [Gamma] _overcolor1 ("Overlay 1 Color", Color) = (1,1,1,0)
        [Gamma] _overcolor2 ("Overlay 2 Color", Color) = (1,1,1,0)
        [Gamma] _overcolor3 ("Overlay 3 Color", Color) = (1,1,1,0)
        _nip ("KKS Nipple UV Remap", Range(0,1)) = 0
        _nipsize ("KKS Nipple Size", Range(0,1)) = 0.5
        _nip_specular ("KKS Overlay 1 Painted Shine", Range(0,1)) = 0
        _tex1mask ("KKS Overlay 1 Mask Encoding", Range(0,1)) = 0
        _alpha_a ("KKS Clothing Mask R", Range(0,1)) = 0
        _alpha_b ("KKS Clothing Mask G", Range(0,1)) = 0
        [MaterialToggle] _SkinMainAlphaClip ("Clip Main Texture Alpha", Float) = 0
        _SpecularPower ("KKS Skin / Cheek Gloss", Range(0,1)) = 1
        _SpecularPowerNail ("KKS Nail / Lip Gloss", Range(0,1)) = 1
        _SkinGameGloss ("Game Gloss Influence", Range(0,1)) = 1
        [MaterialToggle] _UseDetailRAsSpecularMap ("Detail R As Specular Mask", Float) = 0
        [MaterialToggle] _notusetexspecular ("Bypass Moving Painted Highlight", Float) = 1
        _SpeclarHeight ("KKS Painted Highlight Shift", Range(0,1)) = 0.98
        _SkinPatternStrength ("Moving Highlight Mask Strength", Range(0,1)) = 1
        _linetexon ("KKS Internal Lines", Range(0,1)) = 1
        _SkinLineStrength ("Internal Line Strength", Range(0,2)) = 1
        [Gamma] _SkinLineColor ("Internal Line Tint", Color) = (0.2,0.16,0.16,1)
        _SkinGameLineColor ("Game Line Color Influence", Range(0,1)) = 0
        _SkinShadeStrength ("Painted Shade Strength", Range(0,2)) = 1
        _SkinDiffuseNormalDetail ("Diffuse Detail Normal Influence", Range(0,1)) = 1
        _SkinFaceNormalStrength ("Face Mask G Diffuse Normal Softening", Range(0,1)) = 0
        _SkinControlMap ("Skin Control (Soft/Warm/Wet/Unused)", 2D) = "white" {}
        _SkinStrength ("Skin Soft Response", Range(0,1)) = 0
        _SkinWrap ("Skin Light Wrap", Range(0,1)) = 0.25
        _SkinWarmth ("Skin Transition Warmth", Range(0,1)) = 0.25
        _SkinWarmWidth ("Skin Warm Transition Width", Range(0.001,1)) = 0.4
        [Gamma] _SkinWarmColor ("Skin Transition Tint", Color) = (1,0.45,0.3,1)
        _liquidmask ("KKS Liquid Regions", 2D) = "black" {}
        _Texture2 ("KKS Liquid Pattern (RG)", 2D) = "black" {}
        _Texture3 ("KKS Liquid Normal", 2D) = "gray" {}
        _LiquidTiling ("KKS Liquid Offset XY / Scale ZW", Vector) = (0,0,1,1)
        _liquidftop ("Liquid Front Top", Range(0,2)) = 0
        _liquidfbot ("Liquid Front Bottom", Range(0,2)) = 0
        _liquidbtop ("Liquid Back Top", Range(0,2)) = 0
        _liquidbbot ("Liquid Back Bottom", Range(0,2)) = 0
        _liquidface ("Liquid Face", Range(0,2)) = 0
        [Gamma] _SkinLiquidColor ("Liquid Pigment Color", Color) = (0.85,0.85,0.8,1)
        _SkinLiquidColorStrength ("Liquid Pigment Strength", Range(0,1)) = 1
        _SkinLiquidNormalScale ("Liquid Normal Slope", Range(0,2)) = 1
        _SkinLiquidMaterial ("Liquid Layer Strength", Range(0,1)) = 1
        _SkinLiquidRoughness ("Liquid Substrate Roughness", Range(0.04,1)) = 0.25
        [Enum(CommonMap,0,Liquid,1,Wetness,2,Union,3)] _SkinCoatCoverage ("Skin Coat Coverage Source", Float) = 0
        _SkinWetness ("Authored Wetness Strength", Range(0,1)) = 0
        _SkinLiquidCoatNormal ("Liquid Normal In Coat", Range(0,1)) = 0
        _SkinDebugView ("Skin Debug View", Float) = 0
        _LiquidDiffuseNormal ("Liquid Pigment Normal Influence", Range(0,1)) = 0
        _LiquidSpecularStrength ("Liquid Specular Strength", Range(0,2)) = 1
        [Enum(Raw AG,0,Exported AG PNG,1,Unity Normal,2)] _LiquidNormalEncoding ("Liquid Normal Encoding", Float) = 0
        [Enum(KKS Regions,0,Custom Mask,1,Full Surface,2)] _LiquidCoverageMode ("Liquid Coverage Source", Float) = 0
        _LiquidCoverageMap ("Liquid Custom Coverage (R)", 2D) = "white" {}
        _LiquidCutoff ("Liquid Coverage Cutoff", Range(0,1)) = 0.02
        _LiquidEdgeSoftness ("Liquid Edge Softness", Range(0,0.5)) = 0.04
        _LiquidMaxNormalAngle ("Liquid Maximum Normal Angle", Range(5,85)) = 60
        _LiquidNormalAA ("Liquid Normal Filtering", Range(0,2)) = 1
        _LiquidIOR ("Liquid IOR", Range(1,2)) = 1.33
        _LiquidEnvironmentStrength ("Liquid Environment Strength", Range(0,2)) = 1
        _LiquidToonBlend ("Liquid Pigment Toon Blend", Range(0,1)) = 0
        _LiquidEnergyBlend ("Liquid Substrate Attenuation", Range(0,1)) = 0.25
        _LiquidAttenuationNormal ("Liquid Detail in Attenuation", Range(0,1)) = 0
        _LiquidShadowColor ("Liquid Pigment Shadow (RGB tint / A strength)", Color) = (0.65,0.65,0.65,0)
        [Enum(Off,0,Coverage,1,Normal,2,Direct Specular,3,Environment,4,Pigment,5,Raw Coverage,6)] _LiquidDebugView ("Liquid Debug View", Float) = 0
		_ToonNormalInfluence ("Toon Main Normal Influence", Range(0,1)) = 1
		_ToonAA ("Toon Edge Anti Aliasing", Range(0,2)) = 1
		_ToonShadeColor ("Toon Shade Color (RGB tint / A strength)", Color) = (0.35,0.35,0.35,0)
		_ToonMinLighting ("Toon Minimum Lighting", Range(0,1)) = 0.15

        [MaterialToggle] _UseFaceSDF ("Use Face SDF", Float) = 0
        _FaceSDFTex ("Face SDF Threshold Map", 2D) = "white" {}
        _FaceSDFMask ("Face SDF Region (R)", 2D) = "white" {}
        _FaceSDFStrength ("Face SDF Blend", Range(0,1)) = 1
        [Enum(R,0,G,1,B,2,A,3)] _FaceSDFChannel ("Face SDF Channel", Float) = 0
        [Enum(Single,0,MirrorU,1,RGPair,2)] _FaceSDFSideMode ("Face SDF Left Right Source", Float) = 1
        _FaceSDFMirrorU ("Face SDF Mirror Center U", Range(0,1)) = 0.5
        [MaterialToggle] _FaceSDFInvert ("Invert Face SDF", Float) = 0
        [Enum(Cosine,0,Angular,1)] _FaceSDFAngleMode ("Face SDF Angle Encoding", Float) = 0
        _FaceSDFOffset ("Face SDF Threshold Offset", Range(-0.5,0.5)) = 0
        _FaceSDFSoftness ("Face SDF Edge Softness", Range(0.001,0.5)) = 0.03
        [Enum(RendererAxes,0,TrackedHead,1)] _FaceSDFDirectionSource ("Face SDF Direction Source", Float) = 1
        _FaceSDFForward ("Face SDF Local Forward XYZ", Vector) = (0,0,1,0)
        _FaceSDFUp ("Face SDF Local Up XYZ", Vector) = (0,1,0,0)
        [Enum(Off,0,Region,1,Sample,2,Lighting,3)] _FaceSDFDebugView ("Face SDF Debug View", Float) = 0
		_SpecularNormalInfluence ("Specular Main Normal Influence", Range(0,1)) = 1
		_SpecularDetailNormalInfluence ("Specular Detail Normal Influence", Range(0,1)) = 1
		_MatCapNormalInfluence ("MatCap Main Normal Influence", Range(0,1)) = 1
		_MatCapDetailNormalInfluence ("MatCap Detail Normal Influence", Range(0,1)) = 1
		[Gamma] _MatCapColor ("MatCap Color (RGB Tint / A Weight)", Color) = (1,1,1,1)
        [Enum(FollowShadowColor,0,Independent,1)] _SkinShadeColorSource ("Painted Shade Color Source", Float) = 0
        [Gamma] _SkinShadeColor ("Painted Shade Color (RGB / A Unused)", Color) = (0.65,0.65,0.7,1)
		_CastShadowColor ("Cast Shadow Color (RGB Tint / A Weight)", Color) = (1,1,1,0)
		[Enum(Legacy,0,FullAngle,1)] _RampInputMode ("Toon Ramp Angle Domain", Float) = 0
		[Enum(RedChannel,0,RGB,1)] _RampColorMode ("Toon Ramp Color Mode", Float) = 0
		_SkinFaceShadowProtection ("Experimental Face Shadow Protection (NormalMask B)", Range(0,1)) = 0
	        [Enum(Fixed,0,ScreenEdge,1)] _TessellationMode ("Tessellation Density Mode", Float) = 1
        _TessellationFactor ("Tessellation Maximum Factor", Range(1,16)) = 4
        _TessellationEdgeLength ("Tessellation Edge Length (Pixels)", Range(4,64)) = 16
        _TessellationSmooth ("Tessellation Phong Smoothing", Range(0,1)) = 0
        [MaterialToggle] _UseGeometryMask ("Use Geometry Mask", Float) = 0
        _GeometryMask ("Geometry Mask (R Smooth / G Displace)", 2D) = "white" {}
        _DisplacementMap ("Displacement Height (Linear R)", 2D) = "gray" {}
        _DisplacementStrength ("Displacement Strength (World Units)", Range(-0.05,0.05)) = 0
        _DisplacementMidlevel ("Displacement Zero Height", Range(0,1)) = 0.5
        _DisplacementMip ("Geometry Map Mip Level", Range(0,8)) = 0
        _DisplacementNormalStrength ("Displacement Normal Correction", Range(0,1)) = 1
        _TessellationBoundsPadding ("Additional Bounds Padding (World Units)", Range(0,0.1)) = 0
	}

	SubShader
	{
		LOD 600
		Tags { "Queue" = "AlphaTest-100" "RenderType" = "TransparentCutout" }

		Pass
		{
			Name "OUTLINE"
			Tags { "LightMode" = "Always" }
			Cull Off
			ZWrite On
			CGPROGRAM
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma vertex TomTessVertex
			#pragma fragment fragOutline
			#pragma multi_compile_fog
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#include "UnityCG.cginc"
			sampler2D _OutlineWidthMask;
			float4 _OutlineWidthMask_ST;
			#include "TomSkinDepth.cginc"
			float _CullOption;
			float _OutlineOn;
			float _OutlineWidth;
			float _OutlineScreenSpace;
			float _OutlineDepthOffset;
			float _OutlineNormalSource;
			float _DebugView;
			float _LiquidDebugView;
			float4 _OutlineColor;
			struct appdata
			{
				float4 vertex : POSITION;
				float3 normal : NORMAL;
				float2 uv : TEXCOORD0;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};
			struct v2f
			{
				float4 pos : SV_POSITION;
				float2 uv : TEXCOORD0;
				UNITY_FOG_COORDS(1)
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};
			v2f vertOutline(appdata v)
			{
				v2f o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_INITIALIZE_OUTPUT(v2f, o);
				UNITY_TRANSFER_INSTANCE_ID(v, o);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
				float4 basePositionCS = UnityObjectToClipPos(v.vertex);
				float3 positionWS = mul(unity_ObjectToWorld, v.vertex).xyz;
				float3 normalOS = v.normal;
				float3 normalWS = normalize(UnityObjectToWorldNormal(normalOS));
				float2 widthUV = v.uv * _OutlineWidthMask_ST.xy + _OutlineWidthMask_ST.zw;
				float width = _OutlineWidth * tex2Dlod(_OutlineWidthMask, float4(widthUV, 0, 0)).r;
                width *= saturate(1.0 - SAMPLE_TEX2D_LOD(_DetailMask, v.uv * _DetailMask_ST.xy + _DetailMask_ST.zw, 0).b);
				float3 expandedPositionWS = positionWS + normalWS * (width * 0.01);
				float4 worldSpacePositionCS = UnityWorldToClipPos(expandedPositionWS);

				float3 normalVS = mul((float3x3)UNITY_MATRIX_V, normalWS);
				float2 projectedNormal = mul((float2x2)UNITY_MATRIX_P, normalVS.xy);
				projectedNormal /= max(length(projectedNormal), 0.0001);
				float2 pixelSizeCS = 2.0 / _ScreenParams.xy;
				float4 screenSpacePositionCS = basePositionCS;
				screenSpacePositionCS.xy += projectedNormal * pixelSizeCS * width * basePositionCS.w;
				o.pos = lerp(worldSpacePositionCS, screenSpacePositionCS, saturate(_OutlineScreenSpace));
				#if defined(UNITY_REVERSED_Z)
				o.pos.z -= _OutlineDepthOffset * 0.001 * o.pos.w;
				#else
				o.pos.z += _OutlineDepthOffset * 0.001 * o.pos.w;
				#endif
				o.uv = v.uv;
				UNITY_TRANSFER_FOG(o, o.pos);
				return o;
			}
			fixed4 fragOutline(v2f i, fixed faceSign : VFACE) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(i);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
				clip(_OutlineOn - 0.5);
				clip(0.5 - _DebugView);
				clip(0.5 - _LiquidDebugView);
                clip(0.5 - _SkinDebugView);
                clip(0.5 - _FaceSDFDebugView);
                clip(0.5 - _ClearCoatDebugView);
				if (_CullOption > 0.5 && _CullOption < 1.5)
					clip(faceSign);
				else
					clip(-faceSign);
				TomSkinClip(i.uv, TomSkinMainAlpha(i.uv));
				fixed4 color = _OutlineColor;
				UNITY_APPLY_FOG(i.fogCoord, color);
				return color;
			}
			            #define TOM_TESS_SKIN 1
            #define TOM_TESS_OUTLINE 1
            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "FORWARD"
			Tags { "LightMode" = "ForwardBase" }
			Cull [_CullOption]
			ZWrite On
			CGPROGRAM
			#define UNITY_PASS_FORWARDBASE 1
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma vertex TomTessVertex
			#pragma fragment TomFragBase
			#pragma multi_compile_fwdbase nolightmap nodirlightmap nodynlightmap
			#pragma skip_variants LIGHTMAP_ON DYNAMICLIGHTMAP_ON DIRLIGHTMAP_COMBINED SHADOWS_SHADOWMASK LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile_fog
			#pragma multi_compile_instancing
			#pragma multi_compile __ UNITY_SPECCUBE_BOX_PROJECTION
			#pragma multi_compile __ UNITY_SPECCUBE_BLENDING
			#pragma only_renderers d3d11
			#include "UnityCG.cginc"
			#include "UnityStandardUtils.cginc"
			#include "AutoLight.cginc"
			#include "Lighting.cginc"
			#define TOM_SKIN 1
			#include "TomToonInput.cginc"
			#include "TomToonLighting.cginc"
			            #define TOM_TESS_SKIN 1
            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "FORWARDADD"
			Tags { "LightMode" = "ForwardAdd" }
			Blend One One
			ColorMask RGB
			Cull [_CullOption]
			ZWrite Off
			CGPROGRAM
			#define UNITY_PASS_FORWARDADD 1
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma vertex TomTessVertex
			#pragma fragment TomFragAdd
			#pragma multi_compile_fwdadd_fullshadows
			#pragma multi_compile_fog
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#include "UnityCG.cginc"
			#include "UnityStandardUtils.cginc"
			#include "AutoLight.cginc"
			#include "Lighting.cginc"
			#define TOM_SKIN 1
			#include "TomToonInput.cginc"
			#include "TomToonLighting.cginc"
			            #define TOM_TESS_SKIN 1
            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "SHADOWCASTER"
			Tags { "LightMode" = "ShadowCaster" }
			Cull Off
			Offset [_ShadowOffsetFactor], [_ShadowOffsetUnits]
			CGPROGRAM
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma vertex TomTessVertex
			#pragma fragment fragShadow
			#pragma multi_compile_shadowcaster
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#include "UnityCG.cginc"
			#include "TomSkinDepth.cginc"
			float _CullOption;
			struct v2f { float2 uv : TEXCOORD1; V2F_SHADOW_CASTER; };
			v2f vertShadow(appdata_base v)
			{
				v2f o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_INITIALIZE_OUTPUT(v2f, o);
				o.uv = v.texcoord.xy;
				UNITY_BRANCH
				if (_CullOption < 0.5)
				{
					TRANSFER_SHADOW_CASTER_NOPOS_LEGACY(o, o.pos)
				}
				else
				{
					if (_CullOption < 1.5)
						v.normal = -v.normal;
					TRANSFER_SHADOW_CASTER_NORMALOFFSET(o)
				}
				return o;
			}
			float4 fragShadow(v2f i, fixed faceSign : VFACE) : SV_Target
			{
				if (_CullOption > 1.5)
					clip(faceSign);
				else if (_CullOption > 0.5)
					clip(-faceSign);
				TomSkinClip(i.uv, TomSkinMainAlpha(i.uv));
				SHADOW_CASTER_FRAGMENT(i)
			}
			            #define TOM_TESS_SKIN 1
            #define TOM_TESS_SHADOW 1
            #include "TomTessDomain.cginc"
            ENDCG
		}
	}
	Fallback Off
}
