// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Chaux"
{
	Properties
	{
		_T_ChauxBC("T_ChauxBC", 2D) = "white" {}
		_T_ChauxBC1("T_ChauxBC 1", 2D) = "bump" {}
		_Normal("Normal", Range( 0 , 1)) = 0
		_Mursalit("Mursalit", 2D) = "white" {}
		_Float1("Float 1", Range( 0 , 10)) = 0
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

		uniform sampler2D _T_ChauxBC1;
		uniform float4 _T_ChauxBC1_ST;
		uniform float _Normal;
		uniform sampler2D _T_ChauxBC;
		uniform float _Float1;
		uniform sampler2D _Mursalit;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_T_ChauxBC1 = i.uv_texcoord * _T_ChauxBC1_ST.xy + _T_ChauxBC1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _T_ChauxBC1, uv_T_ChauxBC1 ), _Normal );
			float2 temp_cast_0 = (_Float1).xx;
			float2 uv_TexCoord7 = i.uv_texcoord * temp_cast_0;
			o.Albedo = ( tex2D( _T_ChauxBC, uv_TexCoord7 ) * tex2D( _Mursalit, uv_TexCoord7 ) ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;13;-1245.768,-316.1738;Inherit;False;Property;_Float1;Float 1;5;0;Create;True;0;0;0;False;0;False;0;0.2629226;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;7;-1024,-368;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;3;-432,272;Inherit;False;Property;_Normal;Normal;2;0;Create;True;0;0;0;False;0;False;0;0.206;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-640,-432;Inherit;True;Property;_T_ChauxBC;T_ChauxBC;0;0;Create;True;0;0;0;False;0;False;-1;83fc26db67ce89d48a1029e12188d62f;83fc26db67ce89d48a1029e12188d62f;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-576,-240;Inherit;True;Property;_Mursalit;Mursalit;3;0;Create;True;0;0;0;False;0;False;-1;9d823a323e57739499c4c700f0f369ee;9d823a323e57739499c4c700f0f369ee;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;12;-480,-560;Inherit;False;Property;_Float0;Float 0;4;0;Create;True;0;0;0;False;0;False;0.5;0.65;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-112,176;Inherit;True;Property;_T_ChauxBC1;T_ChauxBC 1;1;0;Create;True;0;0;0;False;0;False;-1;674adef08c6bc7e408ca00396e3d5454;674adef08c6bc7e408ca00396e3d5454;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;8;-96,-192;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;11;-160,-544;Inherit;True;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;464,-48;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Chaux;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;7;0;13;0
WireConnection;1;1;7;0
WireConnection;4;1;7;0
WireConnection;2;5;3;0
WireConnection;8;0;1;0
WireConnection;8;1;4;0
WireConnection;11;2;12;0
WireConnection;0;0;8;0
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=8C0C6F266635D3C71CA0FC4F0B2D3B8218CAF757