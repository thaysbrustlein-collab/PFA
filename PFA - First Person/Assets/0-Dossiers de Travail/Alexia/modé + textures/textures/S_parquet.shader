// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_parquet"
{
	Properties
	{
		_Bois6Modif("Bois6Modif", 2D) = "white" {}
		_stained_pine_disp_4k("stained_pine_disp_4k", 2D) = "white" {}
		_stained_pine_nor_gl_4k("stained_pine_nor_gl_4k", 2D) = "bump" {}
		_stained_pine_rough_4k("stained_pine_rough_4k", 2D) = "white" {}
		_Float0("Float 0", Range( 0 , 1)) = 0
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

		uniform sampler2D _stained_pine_nor_gl_4k;
		uniform float4 _stained_pine_nor_gl_4k_ST;
		uniform sampler2D _Bois6Modif;
		uniform float4 _Bois6Modif_ST;
		uniform sampler2D _stained_pine_rough_4k;
		uniform float4 _stained_pine_rough_4k_ST;
		uniform float _Float0;
		uniform sampler2D _stained_pine_disp_4k;
		uniform float4 _stained_pine_disp_4k_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_stained_pine_nor_gl_4k = i.uv_texcoord * _stained_pine_nor_gl_4k_ST.xy + _stained_pine_nor_gl_4k_ST.zw;
			o.Normal = UnpackNormal( tex2D( _stained_pine_nor_gl_4k, uv_stained_pine_nor_gl_4k ) );
			float2 uv_Bois6Modif = i.uv_texcoord * _Bois6Modif_ST.xy + _Bois6Modif_ST.zw;
			o.Albedo = tex2D( _Bois6Modif, uv_Bois6Modif ).rgb;
			float2 uv_stained_pine_rough_4k = i.uv_texcoord * _stained_pine_rough_4k_ST.xy + _stained_pine_rough_4k_ST.zw;
			o.Smoothness = ( tex2D( _stained_pine_rough_4k, uv_stained_pine_rough_4k ) * _Float0 ).r;
			float2 uv_stained_pine_disp_4k = i.uv_texcoord * _stained_pine_disp_4k_ST.xy + _stained_pine_disp_4k_ST.zw;
			o.Occlusion = tex2D( _stained_pine_disp_4k, uv_stained_pine_disp_4k ).r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;4;-640,160;Inherit;True;Property;_stained_pine_rough_4k;stained_pine_rough_4k;3;0;Create;True;0;0;0;False;0;False;-1;fa48f1ca333a2554197bbec7e626f99a;fa48f1ca333a2554197bbec7e626f99a;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;13;-624,384;Inherit;False;Property;_Float0;Float 0;4;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-624,-352;Inherit;True;Property;_Bois6Modif;Bois6Modif;0;0;Create;True;0;0;0;False;0;False;-1;73ef242ac4038054c9a2b4b8658a76d1;73ef242ac4038054c9a2b4b8658a76d1;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;3;-592,-16;Inherit;True;Property;_stained_pine_nor_gl_4k;stained_pine_nor_gl_4k;2;0;Create;True;0;0;0;False;0;False;-1;5829effde5ca79c46a4b426c995acb53;5829effde5ca79c46a4b426c995acb53;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;12;-288,240;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;2;-576,608;Inherit;True;Property;_stained_pine_disp_4k;stained_pine_disp_4k;1;0;Create;True;0;0;0;False;0;False;-1;18d2031730b17fc4d9977dccf7bb3118;18d2031730b17fc4d9977dccf7bb3118;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.TextureCoordinatesNode;14;-1088,-384;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;32,32;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_parquet;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;12;0;4;0
WireConnection;12;1;13;0
WireConnection;0;0;1;0
WireConnection;0;1;3;0
WireConnection;0;4;12;0
WireConnection;0;5;2;0
ASEEND*/
//CHKSM=0C23B1F11BCDB5AF749BDC7DC0A9BCDEE56494D5