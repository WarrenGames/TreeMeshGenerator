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

background{ color srgb 0.75 }

camera{
	location < 0.8, 0.5, 0.975 >
	look_at < 0, 0.45, 0 >
}

light_source{ < 1, 1.5, 1.2 > * 100 color srgb 1 }

#include "../../macros/makeTreeMeshFile.inc"

#declare FlowerPresetNumber = array[6]{"5", "6", "10", "15", "16", "35" }

#debug concat("Rendering tree ", str( Index + 1, 0, 0 ), " / 6.\n" )

#declare MeshFile = concat("writtenMeshesFiles/flowerNumber", FlowerPresetNumber[Index], ".inc");

PT_CreateTreeMeshFile(  MeshFile, concat("treesConfig/cherryTreeFlowerPreset", FlowerPresetNumber[Index], ".inc" ),	"CherryTree" )
				
#include MeshFile
						
object{ CherryTree }