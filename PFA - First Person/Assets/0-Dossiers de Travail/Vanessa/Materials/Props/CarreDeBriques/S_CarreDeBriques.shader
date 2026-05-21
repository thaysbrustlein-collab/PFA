// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_CarreDeBriques"
{
	Properties
	{
		_Color("Color", Range( 0 , 1)) = 0.3832601
		_brickwall_24_basecolor4K("brickwall_24_basecolor-4K", 2D) = "white" {}
		_Color0("Color 0", Color) = (0.8313726,0.6868795,0.5372549,0)
		_brickwall_24_roughness4K("brickwall_24_roughness-4K", 2D) = "white" {}
		_Roughness("Roughness", Range( 0 , 1)) = 1
		_AmbiantOcclusion("Ambiant Occlusion", Range( 0 , 1)) = 0
		_Alpha("Alpha", Range( 0 , 1)) = 0
		_brickwall_24_ambientocclusion4K("brickwall_24_ambientocclusion-4K", 2D) = "white" {}
		_TextureSample0("Texture Sample 0", 2D) = "bump" {}
		_rock_0003_normal_opengl_4k("rock_0003_normal_opengl_4k", 2D) = "bump" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGPROGRAM
		#include "UnityStandardUtils.cginc"
		#pragma target 3.5
		#define ASE_VERSION 19801
		#pragma surface surf Standard keepalpha addshadow fullforwardshadows 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform sampler2D _rock_0003_normal_opengl_4k;
		uniform float4 _rock_0003_normal_opengl_4k_ST;
		uniform sampler2D _TextureSample0;
		uniform float4 _TextureSample0_ST;
		uniform sampler2D _brickwall_24_basecolor4K;
		uniform float4 _brickwall_24_basecolor4K_ST;
		uniform float _Alpha;
		uniform float4 _Color0;
		uniform sampler2D _brickwall_24_roughness4K;
		uniform float4 _brickwall_24_roughness4K_ST;
		uniform float _Color;
		uniform float _Roughness;
		uniform sampler2D _brickwall_24_ambientocclusion4K;
		uniform float4 _brickwall_24_ambientocclusion4K_ST;
		uniform float _AmbiantOcclusion;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_rock_0003_normal_opengl_4k = i.uv_texcoord * _rock_0003_normal_opengl_4k_ST.xy + _rock_0003_normal_opengl_4k_ST.zw;
			float2 uv_TextureSample0 = i.uv_texcoord * _TextureSample0_ST.xy + _TextureSample0_ST.zw;
			o.Normal = BlendNormals( UnpackNormal( tex2D( _rock_0003_normal_opengl_4k, uv_rock_0003_normal_opengl_4k ) ) , UnpackNormal( tex2D( _TextureSample0, uv_TextureSample0 ) ) );
			float2 uv_brickwall_24_basecolor4K = i.uv_texcoord * _brickwall_24_basecolor4K_ST.xy + _brickwall_24_basecolor4K_ST.zw;
			float4 lerpResult2 = lerp( tex2D( _brickwall_24_basecolor4K, uv_brickwall_24_basecolor4K ) , float4( 0,0,0,0 ) , _Alpha);
			float2 uv_brickwall_24_roughness4K = i.uv_texcoord * _brickwall_24_roughness4K_ST.xy + _brickwall_24_roughness4K_ST.zw;
			float4 tex2DNode13 = tex2D( _brickwall_24_roughness4K, uv_brickwall_24_roughness4K );
			float4 lerpResult5 = lerp( lerpResult2 , _Color0 , ( tex2DNode13 * _Color ));
			o.Albedo = lerpResult5.rgb;
			float4 lerpResult8 = lerp( tex2DNode13 , float4( 0,0,0,0 ) , _Roughness);
			o.Smoothness = lerpResult8.r;
			float2 uv_brickwall_24_ambientocclusion4K = i.uv_texcoord * _brickwall_24_ambientocclusion4K_ST.xy + _brickwall_24_ambientocclusion4K_ST.zw;
			float4 lerpResult10 = lerp( tex2D( _brickwall_24_ambientocclusion4K, uv_brickwall_24_ambientocclusion4K ) , float4( 0,0,0,0 ) , _AmbiantOcclusion);
			o.Occlusion = lerpResult10.r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;6;-1488,0;Inherit;False;Property;_Color;Color;0;0;Create;True;0;0;0;False;0;False;0.3832601;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;13;-1894.953,180.0126;Inherit;True;Property;_brickwall_24_roughness4K;brickwall_24_roughness-4K;3;0;Create;True;0;0;0;False;0;False;-1;5cd246944aed69a44987b7da70e68d61;5cd246944aed69a44987b7da70e68d61;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;3;-1200,-512;Inherit;False;Property;_Alpha;Alpha;6;0;Create;True;0;0;0;False;0;False;0;0.201;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;12;-1104,-864;Inherit;True;Property;_brickwall_24_basecolor4K;brickwall_24_basecolor-4K;1;0;Create;True;0;0;0;False;0;False;-1;19f86a8bf3a25cb4f8b9e6aac2e78973;19f86a8bf3a25cb4f8b9e6aac2e78973;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;7;-1120,48;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;9;-1632,400;Inherit;False;Property;_Roughness;Roughness;4;0;Create;True;0;0;0;False;0;False;1;0.684;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;2;-784,-656;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;4;-1152,-304;Inherit;False;Property;_Color0;Color 0;2;0;Create;True;0;0;0;False;0;False;0.8313726,0.6868795,0.5372549,0;0.6037736,0.3046287,0.1281595,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;15;-784,752;Inherit;True;Property;_brickwall_24_ambientocclusion4K;brickwall_24_ambientocclusion-4K;7;0;Create;True;0;0;0;False;0;False;-1;e2ff268348b03cb43a6755485f52cf2c;e2ff268348b03cb43a6755485f52cf2c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;11;-672,1056;Inherit;False;Property;_AmbiantOcclusion;Ambiant Occlusion;5;0;Create;True;0;0;0;False;0;False;0;0.226;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;17;-880,432;Inherit;True;Property;_TextureSample0;Texture Sample 0;8;0;Create;True;0;0;0;False;0;False;-1;aeaa29dba7ce3064bb62ae944ba53e93;aeaa29dba7ce3064bb62ae944ba53e93;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;23;-880,208;Inherit;True;Property;_rock_0003_normal_opengl_4k;rock_0003_normal_opengl_4k;9;0;Create;True;0;0;0;False;0;False;-1;f77fb527acfc1564eaf66f1ba0bf07fe;f77fb527acfc1564eaf66f1ba0bf07fe;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;5;-544,-272;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;8;-1248,256;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;10;-368,768;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.BlendNormalsNode;22;-496,224;Inherit;False;0;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_CarreDeBriques;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;7;0;13;0
WireConnection;7;1;6;0
WireConnection;2;0;12;0
WireConnection;2;2;3;0
WireConnection;5;0;2;0
WireConnection;5;1;4;0
WireConnection;5;2;7;0
WireConnection;8;0;13;0
WireConnection;8;2;9;0
WireConnection;10;0;15;0
WireConnection;10;2;11;0
WireConnection;22;0;23;0
WireConnection;22;1;17;0
WireConnection;0;0;5;0
WireConnection;0;1;22;0
WireConnection;0;4;8;0
WireConnection;0;5;10;0
ASEEND*/
//CHKSM=FDAF6A78F2B48DDD5D950568DDC5C475292BA6B2