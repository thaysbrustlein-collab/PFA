// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_BoisFOnce"
{
	Properties
	{
		_T_BoisFonce("T_BoisFonce", 2D) = "white" {}
		_T_BoisFonce_Normal("T_BoisFonce_Normal", 2D) = "bump" {}
		_Float0("Float 0", Range( 0 , 1)) = 0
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

		uniform sampler2D _T_BoisFonce_Normal;
		uniform float4 _T_BoisFonce_Normal_ST;
		uniform float _Float0;
		uniform sampler2D _T_BoisFonce;
		uniform float4 _T_BoisFonce_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_T_BoisFonce_Normal = i.uv_texcoord * _T_BoisFonce_Normal_ST.xy + _T_BoisFonce_Normal_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _T_BoisFonce_Normal, uv_T_BoisFonce_Normal ), _Float0 );
			float2 uv_T_BoisFonce = i.uv_texcoord * _T_BoisFonce_ST.xy + _T_BoisFonce_ST.zw;
			o.Albedo = tex2D( _T_BoisFonce, uv_T_BoisFonce ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;3;-752,144;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-416,-112;Inherit;True;Property;_T_BoisFonce;T_BoisFonce;0;0;Create;True;0;0;0;False;0;False;-1;e97add3255df1dc4cb8cc3fa10a36e4a;e97add3255df1dc4cb8cc3fa10a36e4a;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-384,112;Inherit;True;Property;_T_BoisFonce_Normal;T_BoisFonce_Normal;1;0;Create;True;0;0;0;False;0;False;-1;52e302b88d0f94348aae10d50857df76;52e302b88d0f94348aae10d50857df76;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_BoisFOnce;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;2;5;3;0
WireConnection;0;0;1;5
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=02B25C2413141497175B5A7FB90552961AA7102E