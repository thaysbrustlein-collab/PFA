// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_BoisLisseClair"
{
	Properties
	{
		_T_BoisLisse("T_BoisLisse", 2D) = "white" {}
		_T_BoisLisse1("T_BoisLisse 1", 2D) = "bump" {}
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

		uniform sampler2D _T_BoisLisse1;
		uniform float4 _T_BoisLisse1_ST;
		uniform float _Float0;
		uniform sampler2D _T_BoisLisse;
		uniform float4 _T_BoisLisse_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_T_BoisLisse1 = i.uv_texcoord * _T_BoisLisse1_ST.xy + _T_BoisLisse1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _T_BoisLisse1, uv_T_BoisLisse1 ), _Float0 );
			float2 uv_T_BoisLisse = i.uv_texcoord * _T_BoisLisse_ST.xy + _T_BoisLisse_ST.zw;
			float4 color4 = IsGammaSpace() ? float4(0.9245283,0.8439866,0.6148986,0) : float4(0.8368256,0.6810859,0.3362141,0);
			o.Albedo = ( tex2D( _T_BoisLisse, uv_T_BoisLisse ).rgb * color4.rgb );
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;3;-800,224;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0.344;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-832,-280;Inherit;True;Property;_T_BoisLisse;T_BoisLisse;0;0;Create;True;0;0;0;False;0;False;-1;22f0ab4364794984c84c2245025acb93;22f0ab4364794984c84c2245025acb93;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;4;-816,-48;Inherit;False;Constant;_Color0;Color 0;3;0;Create;True;0;0;0;False;0;False;0.9245283,0.8439866,0.6148986,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-480,224;Inherit;True;Property;_T_BoisLisse1;T_BoisLisse 1;1;0;Create;True;0;0;0;False;0;False;-1;1a403ae13a0c8a04a958d9596884a912;1a403ae13a0c8a04a958d9596884a912;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;5;-379.9957,4.303345;Inherit;True;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_BoisLisseClair;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;2;5;3;0
WireConnection;5;0;1;5
WireConnection;5;1;4;5
WireConnection;0;0;5;0
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=D38E9E9C391836381A13CB499D0C34D12B6BF95A