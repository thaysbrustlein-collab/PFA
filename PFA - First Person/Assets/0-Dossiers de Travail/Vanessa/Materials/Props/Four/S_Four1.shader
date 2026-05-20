// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_Four1"
{
	Properties
	{
		_rock_0005_normal_opengl_4k("rock_0005_normal_opengl_4k", 2D) = "white" {}
		_rock_0005_roughness_4k("rock_0005_roughness_4k", 2D) = "white" {}
		_rock_0005_color_4k("rock_0005_color_4k", 2D) = "white" {}
		_rock_0005_ao_4k("rock_0005_ao_4k", 2D) = "white" {}
		_Color("Color", Range( 0 , 1)) = 0.2970861
		_Color0("Color 0", Color) = (0.8313726,0.6868795,0.5372549,0)
		_Roughness("Roughness", Range( 0 , 1)) = 0
		_AmbiantOcclusion("Ambiant Occlusion", Range( 0 , 1)) = 0
		_Alpha("Alpha", Range( 0 , 1)) = 0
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

		uniform sampler2D _rock_0005_normal_opengl_4k;
		uniform float4 _rock_0005_normal_opengl_4k_ST;
		uniform sampler2D _rock_0005_color_4k;
		uniform float4 _rock_0005_color_4k_ST;
		uniform float _Alpha;
		uniform float4 _Color0;
		uniform sampler2D _rock_0005_roughness_4k;
		uniform float4 _rock_0005_roughness_4k_ST;
		uniform float _Color;
		uniform float _Roughness;
		uniform sampler2D _rock_0005_ao_4k;
		uniform float4 _rock_0005_ao_4k_ST;
		uniform float _AmbiantOcclusion;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_rock_0005_normal_opengl_4k = i.uv_texcoord * _rock_0005_normal_opengl_4k_ST.xy + _rock_0005_normal_opengl_4k_ST.zw;
			o.Normal = tex2D( _rock_0005_normal_opengl_4k, uv_rock_0005_normal_opengl_4k ).rgb;
			float2 uv_rock_0005_color_4k = i.uv_texcoord * _rock_0005_color_4k_ST.xy + _rock_0005_color_4k_ST.zw;
			float4 lerpResult15 = lerp( tex2D( _rock_0005_color_4k, uv_rock_0005_color_4k ) , float4( 0,0,0,0 ) , _Alpha);
			float2 uv_rock_0005_roughness_4k = i.uv_texcoord * _rock_0005_roughness_4k_ST.xy + _rock_0005_roughness_4k_ST.zw;
			float4 tex2DNode2 = tex2D( _rock_0005_roughness_4k, uv_rock_0005_roughness_4k );
			float4 lerpResult5 = lerp( lerpResult15 , _Color0 , ( tex2DNode2 * _Color ));
			o.Albedo = lerpResult5.rgb;
			float4 lerpResult9 = lerp( tex2DNode2 , float4( 0,0,0,0 ) , _Roughness);
			o.Smoothness = lerpResult9.r;
			float2 uv_rock_0005_ao_4k = i.uv_texcoord * _rock_0005_ao_4k_ST.xy + _rock_0005_ao_4k_ST.zw;
			float4 lerpResult11 = lerp( tex2D( _rock_0005_ao_4k, uv_rock_0005_ao_4k ) , float4( 0,0,0,0 ) , _AmbiantOcclusion);
			o.Occlusion = lerpResult11.r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;2;-1712,16;Inherit;True;Property;_rock_0005_roughness_4k;rock_0005_roughness_4k;1;0;Create;True;0;0;0;False;0;False;-1;fd26a7d8cda45b746b1d2884ed1cb88a;9ae9b0563a878fa45bebf06404dcbf01;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;3;-1312,-624;Inherit;True;Property;_rock_0005_color_4k;rock_0005_color_4k;2;0;Create;True;0;0;0;False;0;False;-1;6a78330f85b469b4bb6cebe8b8e63b4b;6a78330f85b469b4bb6cebe8b8e63b4b;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;14;-944,-464;Inherit;False;Property;_Alpha;Alpha;8;0;Create;True;0;0;0;False;0;False;0;0.214;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;8;-1552,-144;Inherit;False;Property;_Color;Color;4;0;Create;True;0;0;0;False;0;False;0.2970861;0.226;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;4;-784,368;Inherit;True;Property;_rock_0005_ao_4k;rock_0005_ao_4k;3;0;Create;True;0;0;0;False;0;False;-1;fd26a7d8cda45b746b1d2884ed1cb88a;fd26a7d8cda45b746b1d2884ed1cb88a;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;15;-672,-576;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;6;-1040,-336;Inherit;False;Property;_Color0;Color 0;5;0;Create;True;0;0;0;False;0;False;0.8313726,0.6868795,0.5372549,0;1,0.7137255,0.9057922,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;7;-1232,-128;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;10;-1680,256;Inherit;False;Property;_Roughness;Roughness;6;0;Create;True;0;0;0;False;0;False;0;0.418;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;12;-736,608;Inherit;False;Property;_AmbiantOcclusion;Ambiant Occlusion;7;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-1248,304;Inherit;True;Property;_rock_0005_normal_opengl_4k;rock_0005_normal_opengl_4k;0;0;Create;True;0;0;0;False;0;False;-1;d0a12b99831873045aa4f02035727649;d0a12b99831873045aa4f02035727649;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;5;-368,-352;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;9;-1296,112;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;11;-432,320;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_Four1;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;15;0;3;0
WireConnection;15;2;14;0
WireConnection;7;0;2;0
WireConnection;7;1;8;0
WireConnection;5;0;15;0
WireConnection;5;1;6;0
WireConnection;5;2;7;0
WireConnection;9;0;2;0
WireConnection;9;2;10;0
WireConnection;11;0;4;0
WireConnection;11;2;12;0
WireConnection;0;0;5;0
WireConnection;0;1;1;0
WireConnection;0;4;9;0
WireConnection;0;5;11;0
ASEEND*/
//CHKSM=57B29A078577CB22AEEB8975111D345AA8535AAA