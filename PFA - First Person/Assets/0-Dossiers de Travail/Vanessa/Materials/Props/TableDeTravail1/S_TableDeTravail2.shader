// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_TableDeTravail2"
{
	Properties
	{
		_Wood049_4KJPG_Displacement("Wood049_4K-JPG_Displacement", 2D) = "white" {}
		_Wood049_4KJPG_NormalGL("Wood049_4K-JPG_NormalGL", 2D) = "white" {}
		_Wood049_4KJPG_Roughness("Wood049_4K-JPG_Roughness", 2D) = "white" {}
		_Color("Color", Range( 0 , 1)) = 0.3832601
		_Color0("Color 0", Color) = (0.8313726,0.6868795,0.5372549,0)
		_Roughness("Roughness", Range( 0 , 1)) = 0
		_AmbiantOcclusion("Ambiant Occlusion", Range( 0 , 1)) = 0
		_Alpha("Alpha", Range( 0 , 1)) = 0
		_Wood049_4KJPG_Color2("Wood049_4K-JPG_Color - 2", 2D) = "white" {}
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

		uniform sampler2D _Wood049_4KJPG_NormalGL;
		uniform float4 _Wood049_4KJPG_NormalGL_ST;
		uniform sampler2D _Wood049_4KJPG_Color2;
		uniform float4 _Wood049_4KJPG_Color2_ST;
		uniform float _Alpha;
		uniform float4 _Color0;
		uniform sampler2D _Wood049_4KJPG_Roughness;
		uniform float4 _Wood049_4KJPG_Roughness_ST;
		uniform float _Color;
		uniform float _Roughness;
		uniform sampler2D _Wood049_4KJPG_Displacement;
		uniform float4 _Wood049_4KJPG_Displacement_ST;
		uniform float _AmbiantOcclusion;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Wood049_4KJPG_NormalGL = i.uv_texcoord * _Wood049_4KJPG_NormalGL_ST.xy + _Wood049_4KJPG_NormalGL_ST.zw;
			o.Normal = tex2D( _Wood049_4KJPG_NormalGL, uv_Wood049_4KJPG_NormalGL ).rgb;
			float2 uv_Wood049_4KJPG_Color2 = i.uv_texcoord * _Wood049_4KJPG_Color2_ST.xy + _Wood049_4KJPG_Color2_ST.zw;
			float4 lerpResult15 = lerp( tex2D( _Wood049_4KJPG_Color2, uv_Wood049_4KJPG_Color2 ) , float4( 0,0,0,0 ) , _Alpha);
			float2 uv_Wood049_4KJPG_Roughness = i.uv_texcoord * _Wood049_4KJPG_Roughness_ST.xy + _Wood049_4KJPG_Roughness_ST.zw;
			float4 tex2DNode4 = tex2D( _Wood049_4KJPG_Roughness, uv_Wood049_4KJPG_Roughness );
			float4 lerpResult17 = lerp( lerpResult15 , _Color0 , ( tex2DNode4 * _Color ));
			o.Albedo = lerpResult17.rgb;
			float4 lerpResult21 = lerp( tex2DNode4 , float4( 0,0,0,0 ) , _Roughness);
			o.Smoothness = lerpResult21.r;
			float2 uv_Wood049_4KJPG_Displacement = i.uv_texcoord * _Wood049_4KJPG_Displacement_ST.xy + _Wood049_4KJPG_Displacement_ST.zw;
			float4 lerpResult5 = lerp( tex2D( _Wood049_4KJPG_Displacement, uv_Wood049_4KJPG_Displacement ) , float4( 0,0,0,0 ) , _AmbiantOcclusion);
			o.Occlusion = lerpResult5.r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;19;-1552,16;Inherit;False;Property;_Color;Color;3;0;Create;True;0;0;0;False;0;False;0.3832601;0.226;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;4;-1940,176;Inherit;True;Property;_Wood049_4KJPG_Roughness;Wood049_4K-JPG_Roughness;2;0;Create;True;0;0;0;False;0;False;-1;4549d6223f394cd43a5e65e7e204b332;4549d6223f394cd43a5e65e7e204b332;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;16;-1280,-608;Inherit;False;Property;_Alpha;Alpha;7;0;Create;True;0;0;0;False;0;False;0;0.214;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;24;-1296,-832;Inherit;True;Property;_Wood049_4KJPG_Color2;Wood049_4K-JPG_Color - 2;8;0;Create;True;0;0;0;False;0;False;-1;9c6e6d35fafe73743b174e1e658e85ce;18ecdda6a8c1a2a4e9a2cf8359fc9d37;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-960,784;Inherit;True;Property;_Wood049_4KJPG_Displacement;Wood049_4K-JPG_Displacement;0;0;Create;True;0;0;0;False;0;False;-1;9e2b954d2929b9c49b79ca3d4b85dbf6;9e2b954d2929b9c49b79ca3d4b85dbf6;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;6;-768,1088;Inherit;False;Property;_AmbiantOcclusion;Ambiant Occlusion;6;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;20;-1168,64;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;15;-864,-752;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;18;-1232,-400;Inherit;False;Property;_Color0;Color 0;4;0;Create;True;0;0;0;False;0;False;0.8313726,0.6868795,0.5372549,0;1,0.7137255,0.9057922,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;22;-1680,416;Inherit;False;Property;_Roughness;Roughness;5;0;Create;True;0;0;0;False;0;False;0;0.418;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;17;-592,-256;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;5;-464,800;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;21;-1296,272;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;3;-832,304;Inherit;True;Property;_Wood049_4KJPG_NormalGL;Wood049_4K-JPG_NormalGL;1;0;Create;True;0;0;0;False;0;False;-1;f2df48947fa81a349afab8795dd05fcc;44be3e1d0b9e1c54086032bdceeffc70;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;-16,-16;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_TableDeTravail2;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;20;0;4;0
WireConnection;20;1;19;0
WireConnection;15;0;24;0
WireConnection;15;2;16;0
WireConnection;17;0;15;0
WireConnection;17;1;18;0
WireConnection;17;2;20;0
WireConnection;5;0;2;0
WireConnection;5;2;6;0
WireConnection;21;0;4;0
WireConnection;21;2;22;0
WireConnection;0;0;17;0
WireConnection;0;1;3;0
WireConnection;0;4;21;0
WireConnection;0;5;5;0
ASEEND*/
//CHKSM=265BF38C47A05180A01DF247AB3C14BFE8D21AAC