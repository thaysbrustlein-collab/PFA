// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_BoisRougeFonce"
{
	Properties
	{
		_T_BoisRougeFonce("T_BoisRougeFonce", 2D) = "white" {}
		_T_BoisRougeFonce1("T_BoisRougeFonce 1", 2D) = "bump" {}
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

		uniform sampler2D _T_BoisRougeFonce1;
		uniform float4 _T_BoisRougeFonce1_ST;
		uniform float _Float0;
		uniform sampler2D _T_BoisRougeFonce;
		uniform float4 _T_BoisRougeFonce_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_T_BoisRougeFonce1 = i.uv_texcoord * _T_BoisRougeFonce1_ST.xy + _T_BoisRougeFonce1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _T_BoisRougeFonce1, uv_T_BoisRougeFonce1 ), _Float0 );
			float2 uv_T_BoisRougeFonce = i.uv_texcoord * _T_BoisRougeFonce_ST.xy + _T_BoisRougeFonce_ST.zw;
			o.Albedo = tex2D( _T_BoisRougeFonce, uv_T_BoisRougeFonce ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;3;-704,192;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-352,-96;Inherit;True;Property;_T_BoisRougeFonce;T_BoisRougeFonce;0;0;Create;True;0;0;0;False;0;False;-1;edf46bc4823659c43a449e1e4686bd4f;edf46bc4823659c43a449e1e4686bd4f;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-336,176;Inherit;True;Property;_T_BoisRougeFonce1;T_BoisRougeFonce 1;1;0;Create;True;0;0;0;False;0;False;-1;e0b52191cdd3296469a9ed843a886eb1;e0b52191cdd3296469a9ed843a886eb1;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_BoisRougeFonce;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;2;5;3;0
WireConnection;0;0;1;5
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=C8A59BA9DA35D492EF068063EDD80EDA0786C827