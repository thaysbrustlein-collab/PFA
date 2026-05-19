// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Poster"
{
	Properties
	{
		[NoScaleOffset]_Albedo("Albedo", 2D) = "white" {}
		[NoScaleOffset]_PaperNormal("Paper Normal", 2D) = "bump" {}
		[NoScaleOffset]_PaperPatter("Paper Patter", 2D) = "white" {}
		_PaperTiling("Paper Tiling", Float) = 1
		_Paper2Tiling("Paper 2 Tiling", Float) = 1
		_Min("Min", Float) = 0
		_Max("Max", Float) = 1
		_Normal2("Normal 2", 2D) = "bump" {}
		_Paper2Intensity("Paper 2 Intensity", Float) = 1
		_image("image", 2D) = "bump" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _texcoord3( "", 2D ) = "white" {}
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
			float2 uv3_texcoord3;
		};

		uniform sampler2D _PaperNormal;
		uniform float _PaperTiling;
		uniform sampler2D _Normal2;
		uniform float _Paper2Tiling;
		uniform float _Paper2Intensity;
		uniform sampler2D _image;
		uniform sampler2D _Albedo;
		uniform sampler2D _PaperPatter;
		uniform float _Min;
		uniform float _Max;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 appendResult8 = (float2(2.5 , 1.0));
			float2 temp_output_6_0 = ( i.uv_texcoord * _PaperTiling * appendResult8 );
			o.Normal = BlendNormals( BlendNormals( UnpackNormal( tex2D( _PaperNormal, temp_output_6_0 ) ) , UnpackScaleNormal( tex2D( _Normal2, ( i.uv_texcoord * appendResult8 * _Paper2Tiling ) ), _Paper2Intensity ) ) , UnpackNormal( tex2D( _image, i.uv3_texcoord3 ) ) );
			float2 uv_Albedo1 = i.uv_texcoord;
			float4 tex2DNode1 = tex2D( _Albedo, uv_Albedo1 );
			float3 temp_output_1_5 = tex2DNode1.rgb;
			o.Albedo = temp_output_1_5;
			float clampResult20 = clamp( (_Min + (tex2D( _PaperPatter, temp_output_6_0 ).r - 0.0) * (_Max - _Min) / (1.0 - 0.0)) , 0.0 , 1.0 );
			o.Occlusion = clampResult20;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.TextureCoordinatesNode;5;-1936,-16;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;8;-1840,272;Inherit;False;FLOAT2;4;0;FLOAT;2.5;False;1;FLOAT;1;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;7;-1936,144;Inherit;False;Property;_PaperTiling;Paper Tiling;3;0;Create;True;0;0;0;False;0;False;1;1.68;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;25;-1808,384;Inherit;False;Property;_Paper2Tiling;Paper 2 Tiling;4;0;Create;True;0;0;0;False;0;False;1;0.64;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;6;-1632,64;Inherit;False;3;3;0;FLOAT2;0,0;False;1;FLOAT;0;False;2;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;24;-1474.902,262.3202;Inherit;False;3;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;26;-976,672;Inherit;False;Property;_Paper2Intensity;Paper 2 Intensity;8;0;Create;True;0;0;0;False;0;False;1;2.33;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;3;-1344,-80;Inherit;True;Property;_PaperPatter;Paper Patter;2;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;-1;dcd539fc91937d7489157551a00b1961;dcd539fc91937d7489157551a00b1961;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;21;-817.6396,97.93065;Inherit;False;Property;_Min;Min;5;0;Create;True;0;0;0;False;0;False;0;-2.3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;22;-816,176;Inherit;False;Property;_Max;Max;6;0;Create;True;0;0;0;False;0;False;1;1.85;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-720,368;Inherit;True;Property;_PaperNormal;Paper Normal;1;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;-1;a7091f28807dba4468617378e69bafd2;a7091f28807dba4468617378e69bafd2;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;23;-688,608;Inherit;True;Property;_Normal2;Normal 2;7;0;Create;True;0;0;0;False;0;False;-1;e02b61facf0d4e24c9c661d28763fc44;e02b61facf0d4e24c9c661d28763fc44;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.TextureCoordinatesNode;29;-1081.955,880.944;Inherit;False;2;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TFHCRemapNode;19;-560,32;Inherit;True;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;0;False;4;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;30;-720,896;Inherit;True;Property;_image;image;9;0;Create;True;0;0;0;False;0;False;-1;30371aa9013244644af38ab989cfe734;30371aa9013244644af38ab989cfe734;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.BlendNormalsNode;27;-188.7385,533.6226;Inherit;False;0;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SamplerNode;1;-576,-208;Inherit;True;Property;_Albedo;Albedo;0;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;-1;7e49abaaa6ee511468de8059b5abfeb7;7e49abaaa6ee511468de8059b5abfeb7;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ClampOpNode;20;-224,48;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;16;80,128;Inherit;False;Constant;_Color0;Color 0;4;0;Create;True;0;0;0;False;0;False;0.02520132,1,0,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;17;144,-80;Inherit;False;Constant;_Color1;Color 1;4;0;Create;True;0;0;0;False;0;False;0.5471698,0.5471698,0.5471698,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;9;-1360,576;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;4;-16,-48;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.BlendNormalsNode;31;55.33411,554.7032;Inherit;False;0;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1424,-64;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Poster;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;6;0;5;0
WireConnection;6;1;7;0
WireConnection;6;2;8;0
WireConnection;24;0;5;0
WireConnection;24;1;8;0
WireConnection;24;2;25;0
WireConnection;3;1;6;0
WireConnection;2;1;6;0
WireConnection;23;1;24;0
WireConnection;23;5;26;0
WireConnection;19;0;3;1
WireConnection;19;3;21;0
WireConnection;19;4;22;0
WireConnection;30;1;29;0
WireConnection;27;0;2;0
WireConnection;27;1;23;0
WireConnection;20;0;19;0
WireConnection;4;0;1;5
WireConnection;4;1;20;0
WireConnection;31;0;27;0
WireConnection;31;1;30;0
WireConnection;0;0;1;5
WireConnection;0;1;31;0
WireConnection;0;5;20;0
ASEEND*/
//CHKSM=B9D3320AD64E942F238DF32C47E7D1B47F6C2D4B