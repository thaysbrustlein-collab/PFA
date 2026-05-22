// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Bamboo"
{
	Properties
	{
		[Header(Translucency)]
		_Translucency("Strength", Range( 0 , 50)) = 1
		_TransNormalDistortion("Normal Distortion", Range( 0 , 1)) = 0.1
		_TransScattering("Scaterring Falloff", Range( 1 , 50)) = 2
		_TransDirect("Direct", Range( 0 , 1)) = 1
		_TransAmbient("Ambient", Range( 0 , 1)) = 0.2
		_TransShadow("Shadow", Range( 0 , 1)) = 0.9
		_Bamboo001C_4KJPG_Displacement("Bamboo001C_4K-JPG_Displacement", 2D) = "white" {}
		_Bamboo001C_4KJPG_AmbientOcclusion("Bamboo001C_4K-JPG_AmbientOcclusion", 2D) = "white" {}
		_Bamboo001C_4KJPG_Color("Bamboo001C_4K-JPG_Color", 2D) = "white" {}
		_Bamboo001C_4KJPG_Roughness("Bamboo001C_4K-JPG_Roughness", 2D) = "white" {}
		_Bamboo001C_4KJPG_Opacity("Bamboo001C_4K-JPG_Opacity", 2D) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGPROGRAM
		#include "UnityPBSLighting.cginc"
		#pragma target 3.5
		#define ASE_VERSION 19801
		#pragma surface surf StandardCustom keepalpha addshadow fullforwardshadows exclude_path:deferred 
		struct Input
		{
			float2 uv_texcoord;
		};

		struct SurfaceOutputStandardCustom
		{
			half3 Albedo;
			half3 Normal;
			half3 Emission;
			half Metallic;
			half Smoothness;
			half Occlusion;
			half Alpha;
			half3 Transmission;
			half3 Translucency;
		};

		uniform sampler2D _Bamboo001C_4KJPG_Color;
		uniform float4 _Bamboo001C_4KJPG_Color_ST;
		uniform sampler2D _Bamboo001C_4KJPG_Roughness;
		uniform float4 _Bamboo001C_4KJPG_Roughness_ST;
		uniform sampler2D _Bamboo001C_4KJPG_AmbientOcclusion;
		uniform float4 _Bamboo001C_4KJPG_AmbientOcclusion_ST;
		uniform sampler2D _Bamboo001C_4KJPG_Displacement;
		uniform float4 _Bamboo001C_4KJPG_Displacement_ST;
		uniform half _Translucency;
		uniform half _TransNormalDistortion;
		uniform half _TransScattering;
		uniform half _TransDirect;
		uniform half _TransAmbient;
		uniform half _TransShadow;
		uniform sampler2D _Bamboo001C_4KJPG_Opacity;
		uniform float4 _Bamboo001C_4KJPG_Opacity_ST;

		inline half4 LightingStandardCustom(SurfaceOutputStandardCustom s, half3 viewDir, UnityGI gi )
		{
			#if !defined(DIRECTIONAL)
			float3 lightAtten = gi.light.color;
			#else
			float3 lightAtten = lerp( _LightColor0.rgb, gi.light.color, _TransShadow );
			#endif
			half3 lightDir = gi.light.dir + s.Normal * _TransNormalDistortion;
			half transVdotL = pow( saturate( dot( viewDir, -lightDir ) ), _TransScattering );
			half3 translucency = lightAtten * (transVdotL * _TransDirect + gi.indirect.diffuse * _TransAmbient) * s.Translucency;
			half4 c = half4( s.Albedo * translucency * _Translucency, 0 );

			half3 transmission = max(0 , -dot(s.Normal, gi.light.dir)) * gi.light.color * s.Transmission;
			half4 d = half4(s.Albedo * transmission , 0);

			SurfaceOutputStandard r;
			r.Albedo = s.Albedo;
			r.Normal = s.Normal;
			r.Emission = s.Emission;
			r.Metallic = s.Metallic;
			r.Smoothness = s.Smoothness;
			r.Occlusion = s.Occlusion;
			r.Alpha = s.Alpha;
			return LightingStandard (r, viewDir, gi) + c + d;
		}

		inline void LightingStandardCustom_GI(SurfaceOutputStandardCustom s, UnityGIInput data, inout UnityGI gi )
		{
			#if defined(UNITY_PASS_DEFERRED) && UNITY_ENABLE_REFLECTION_BUFFERS
				gi = UnityGlobalIllumination(data, s.Occlusion, s.Normal);
			#else
				UNITY_GLOSSY_ENV_FROM_SURFACE( g, s, data );
				gi = UnityGlobalIllumination( data, s.Occlusion, s.Normal, g );
			#endif
		}

		void surf( Input i , inout SurfaceOutputStandardCustom o )
		{
			float2 uv_Bamboo001C_4KJPG_Color = i.uv_texcoord * _Bamboo001C_4KJPG_Color_ST.xy + _Bamboo001C_4KJPG_Color_ST.zw;
			o.Albedo = tex2D( _Bamboo001C_4KJPG_Color, uv_Bamboo001C_4KJPG_Color ).rgb;
			float2 uv_Bamboo001C_4KJPG_Roughness = i.uv_texcoord * _Bamboo001C_4KJPG_Roughness_ST.xy + _Bamboo001C_4KJPG_Roughness_ST.zw;
			o.Metallic = tex2D( _Bamboo001C_4KJPG_Roughness, uv_Bamboo001C_4KJPG_Roughness ).rgb.x;
			float2 uv_Bamboo001C_4KJPG_AmbientOcclusion = i.uv_texcoord * _Bamboo001C_4KJPG_AmbientOcclusion_ST.xy + _Bamboo001C_4KJPG_AmbientOcclusion_ST.zw;
			o.Occlusion = tex2D( _Bamboo001C_4KJPG_AmbientOcclusion, uv_Bamboo001C_4KJPG_AmbientOcclusion ).rgb.x;
			float2 uv_Bamboo001C_4KJPG_Displacement = i.uv_texcoord * _Bamboo001C_4KJPG_Displacement_ST.xy + _Bamboo001C_4KJPG_Displacement_ST.zw;
			o.Transmission = tex2D( _Bamboo001C_4KJPG_Displacement, uv_Bamboo001C_4KJPG_Displacement ).rgb;
			float2 uv_Bamboo001C_4KJPG_Opacity = i.uv_texcoord * _Bamboo001C_4KJPG_Opacity_ST.xy + _Bamboo001C_4KJPG_Opacity_ST.zw;
			o.Translucency = tex2D( _Bamboo001C_4KJPG_Opacity, uv_Bamboo001C_4KJPG_Opacity ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;2;-688,-352;Inherit;True;Property;_Bamboo001C_4KJPG_Color;Bamboo001C_4K-JPG_Color;9;0;Create;True;0;0;0;False;0;False;-1;88070ec4179030b47bd84cc06c6f7b9a;88070ec4179030b47bd84cc06c6f7b9a;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;3;-688,-112;Inherit;True;Property;_Bamboo001C_4KJPG_NormalGL;Bamboo001C_4K-JPG_NormalGL;10;0;Create;True;0;0;0;False;0;False;-1;b40d7877d2b868342be4c4ac43111dac;b40d7877d2b868342be4c4ac43111dac;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-672,112;Inherit;True;Property;_Bamboo001C_4KJPG_Roughness;Bamboo001C_4K-JPG_Roughness;11;0;Create;True;0;0;0;False;0;False;-1;9ae804c6c06184044af0c8a9e0f57306;9ae804c6c06184044af0c8a9e0f57306;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;1;-688,352;Inherit;True;Property;_Bamboo001C_4KJPG_AmbientOcclusion;Bamboo001C_4K-JPG_AmbientOcclusion;8;0;Create;True;0;0;0;False;0;False;-1;676b25578f425ae4db74fbb7189e64e7;676b25578f425ae4db74fbb7189e64e7;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;5;-672,544;Inherit;True;Property;_Bamboo001C_4KJPG_Opacity;Bamboo001C_4K-JPG_Opacity;12;0;Create;True;0;0;0;False;0;False;-1;40f0d58d8ece1a543b0301d60ed0d1ea;40f0d58d8ece1a543b0301d60ed0d1ea;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;6;-501.9059,822.9346;Inherit;True;Property;_Bamboo001C_4KJPG_Displacement;Bamboo001C_4K-JPG_Displacement;7;0;Create;True;0;0;0;False;0;False;-1;5a6c711c75bd63e4ab1e752c5c2911eb;5a6c711c75bd63e4ab1e752c5c2911eb;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Bamboo;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;ForwardOnly;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;0;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;0;0;2;5
WireConnection;0;3;4;5
WireConnection;0;5;1;5
WireConnection;0;6;6;5
WireConnection;0;7;5;5
ASEEND*/
//CHKSM=C70D1A9ED328D8144F2E164515AA20EC9B197B60