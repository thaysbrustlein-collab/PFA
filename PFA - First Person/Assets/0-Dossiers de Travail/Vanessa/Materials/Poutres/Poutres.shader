// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Poutres"
{
	Properties
	{
		_wood_0048_color_4k("wood_0048_color_4k", 2D) = "white" {}
		_wood_0048_ao_4k("wood_0048_ao_4k", 2D) = "white" {}
		_wood_0048_normal_opengl_4k("wood_0048_normal_opengl_4k", 2D) = "white" {}
		_wood_0048_roughness_4k("wood_0048_roughness_4k", 2D) = "white" {}
		_NormalMap("Normal Map", Range( 0 , 1)) = 0
		_Roughness("Roughness", Range( 0 , 1)) = 0
		_AmbiantOcclusion("Ambiant Occlusion", Range( 0 , 1)) = 0
		_Color("Color", Range( 0 , 1)) = 0.1549444
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGPROGRAM
		#pragma target 3.5
		#define ASE_VERSION 19801
		#pragma surface surf Standard keepalpha addshadow fullforwardshadows 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform sampler2D _wood_0048_normal_opengl_4k;
		uniform float4 _wood_0048_normal_opengl_4k_ST;
		uniform float _NormalMap;
		uniform sampler2D _wood_0048_color_4k;
		uniform float4 _wood_0048_color_4k_ST;
		uniform sampler2D _wood_0048_roughness_4k;
		uniform float4 _wood_0048_roughness_4k_ST;
		uniform float _Color;
		uniform float _Roughness;
		uniform sampler2D _wood_0048_ao_4k;
		uniform float4 _wood_0048_ao_4k_ST;
		uniform float _AmbiantOcclusion;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_wood_0048_normal_opengl_4k = i.uv_texcoord * _wood_0048_normal_opengl_4k_ST.xy + _wood_0048_normal_opengl_4k_ST.zw;
			float4 lerpResult17 = lerp( tex2D( _wood_0048_normal_opengl_4k, uv_wood_0048_normal_opengl_4k ) , float4( 0,0,0,0 ) , _NormalMap);
			o.Normal = lerpResult17.rgb;
			float2 uv_wood_0048_color_4k = i.uv_texcoord * _wood_0048_color_4k_ST.xy + _wood_0048_color_4k_ST.zw;
			float4 color24 = IsGammaSpace() ? float4(0.8962264,0.4891966,0.3931559,0) : float4(0.7799658,0.2041776,0.1281221,0);
			float2 uv_wood_0048_roughness_4k = i.uv_texcoord * _wood_0048_roughness_4k_ST.xy + _wood_0048_roughness_4k_ST.zw;
			float4 tex2DNode14 = tex2D( _wood_0048_roughness_4k, uv_wood_0048_roughness_4k );
			float4 lerpResult23 = lerp( tex2D( _wood_0048_color_4k, uv_wood_0048_color_4k ) , color24 , ( tex2DNode14 * _Color ));
			o.Albedo = lerpResult23.rgb;
			float4 lerpResult19 = lerp( tex2DNode14 , float4( 0,0,0,0 ) , _Roughness);
			o.Smoothness = lerpResult19.r;
			float2 uv_wood_0048_ao_4k = i.uv_texcoord * _wood_0048_ao_4k_ST.xy + _wood_0048_ao_4k_ST.zw;
			float4 lerpResult21 = lerp( tex2D( _wood_0048_ao_4k, uv_wood_0048_ao_4k ) , float4( 0,0,0,0 ) , _AmbiantOcclusion);
			o.Occlusion = lerpResult21.r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;14;-1536,96;Inherit;True;Property;_wood_0048_roughness_4k;wood_0048_roughness_4k;3;0;Create;True;0;0;0;False;0;False;-1;c6627d1e7b1eb2644a1a9a352b192d68;c6627d1e7b1eb2644a1a9a352b192d68;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;26;-1136,-112;Inherit;False;Property;_Color;Color;7;0;Create;True;0;0;0;False;0;False;0.1549444;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;11;-848,752;Inherit;True;Property;_wood_0048_ao_4k;wood_0048_ao_4k;1;0;Create;True;0;0;0;False;0;False;-1;c21b4e472599d7941861acda3636049c;c21b4e472599d7941861acda3636049c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;13;-880,368;Inherit;True;Property;_wood_0048_normal_opengl_4k;wood_0048_normal_opengl_4k;2;0;Create;True;0;0;0;False;0;False;-1;8ba1889d8259a944691d2ecc49dd93c0;8ba1889d8259a944691d2ecc49dd93c0;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;18;-800,576;Inherit;False;Property;_NormalMap;Normal Map;4;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;24;-832,-176;Inherit;False;Constant;_Color0;Color 0;7;0;Create;True;0;0;0;False;0;False;0.8962264,0.4891966,0.3931559,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;10;-944,-368;Inherit;True;Property;_wood_0048_color_4k;wood_0048_color_4k;0;0;Create;True;0;0;0;False;0;False;-1;577a074717562704794540ca57921bf5;577a074717562704794540ca57921bf5;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;20;-1520,288;Inherit;False;Property;_Roughness;Roughness;5;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;22;-816,992;Inherit;False;Property;_AmbiantOcclusion;Ambiant Occlusion;6;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;25;-800,32;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;23;-352,-288;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;17;-496,448;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;19;-1216,160;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;21;-496,864;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;160,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Poutres;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;25;0;14;0
WireConnection;25;1;26;0
WireConnection;23;0;10;0
WireConnection;23;1;24;0
WireConnection;23;2;25;0
WireConnection;17;0;13;0
WireConnection;17;2;18;0
WireConnection;19;0;14;0
WireConnection;19;2;20;0
WireConnection;21;0;11;0
WireConnection;21;2;22;0
WireConnection;0;0;23;0
WireConnection;0;1;17;0
WireConnection;0;4;19;0
WireConnection;0;5;21;0
ASEEND*/
//CHKSM=22C4F2AF977C0BE940603E4A0051282DF6CD07A0