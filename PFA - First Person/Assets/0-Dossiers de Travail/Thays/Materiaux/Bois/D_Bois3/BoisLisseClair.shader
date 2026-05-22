// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "BoisLisseClair"
{
	Properties
	{
		_Boismodifclair("Boismodif clair", 2D) = "white" {}
		_Boismodifclair1("Boismodif clair 1", 2D) = "bump" {}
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

		uniform sampler2D _Boismodifclair1;
		uniform float4 _Boismodifclair1_ST;
		uniform float _Float0;
		uniform sampler2D _Boismodifclair;
		uniform float4 _Boismodifclair_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Boismodifclair1 = i.uv_texcoord * _Boismodifclair1_ST.xy + _Boismodifclair1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _Boismodifclair1, uv_Boismodifclair1 ), _Float0 );
			float2 uv_Boismodifclair = i.uv_texcoord * _Boismodifclair_ST.xy + _Boismodifclair_ST.zw;
			float4 color4 = IsGammaSpace() ? float4(0.764151,0.695891,0.4000979,0) : float4(0.5448383,0.4421593,0.132937,0);
			o.Albedo = ( tex2D( _Boismodifclair, uv_Boismodifclair ).rgb * color4.rgb );
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.ColorNode;4;-768,16;Inherit;False;Constant;_Color0;Color 0;2;0;Create;True;0;0;0;False;0;False;0.764151,0.695891,0.4000979,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;1;-832,-240;Inherit;True;Property;_Boismodifclair;Boismodif clair;0;0;Create;True;0;0;0;False;0;False;-1;adf671a6d728ee74eb64ea706790e4bb;adf671a6d728ee74eb64ea706790e4bb;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;5;-752,336;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-349.9544,288.2221;Inherit;True;Property;_Boismodifclair1;Boismodif clair 1;1;0;Create;True;0;0;0;False;0;False;-1;51f4abe222ee05d488e433f7c49966af;51f4abe222ee05d488e433f7c49966af;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3;-400,-96;Inherit;True;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;BoisLisseClair;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;2;5;5;0
WireConnection;3;0;1;5
WireConnection;3;1;4;5
WireConnection;0;0;3;0
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=8EE2B206A74E8BAE4F77534DF18A5AEE9AA6D906