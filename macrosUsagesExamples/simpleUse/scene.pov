#version 3.7;

#declare UseRadiosity = true;

global_settings{ assumed_gamma 1.0 
	#if( UseRadiosity )
		#default { finish{ ambient 0 } }
		radiosity{
			pretrace_start 64 / image_width
			pretrace_end 4 / image_width
			count 800
			nearest_count 9
			recursion_limit 1
		}
	#end
}

background{ color srgb 1 }

camera{
	location < 1.15, 0.8 , 1.01 >
	look_at < 0, 0.7, 0 >
}

light_source{ < 1, 2, 1.2 > * 100 color srgb 1 }

//If you don't want debugging informations in the console, set this variable below to false or 0
//If this variable is not defined you don't get debugging infos (the default behavior).
#declare PT_DebugIsActive = true;

//Loading the set of macros
#include "../../macros/makeTreeMeshFile.inc"

//The name of the future mesh file:
#declare MeshFile = "meshTreeFile.inc";

//The macro will load the maple variables in maple.inc (or else if you want to change of tree that will describe 
//how the tree will be built and written in a mesh{} object with triangles in a file. It may take a couple of 
//minutes to write the mesh file. There are many ready-to-use trees in the 'treesConfig' directory, you can change
//the second parameter of the macro like you want.
PT_CreateTreeMeshFile( MeshFile, "treeConfig/maple.inc", "MeshName" )

//If we come here without parsing error, that means the mesh file was flawlessly written ! ;-)
#include MeshFile

//The name of the tree object is the same as the third parameter of the 'PT_CreateTreeMeshFile()' macro ( without the quotes ).
object{ MeshName }

plane{ y, 0 pigment{ checker color srgb 0.8, color srgb 0.6 } }
