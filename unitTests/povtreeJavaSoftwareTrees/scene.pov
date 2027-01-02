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

#declare TreeIndex = clock;
#declare PT_DebugIsActive = true;
#include "config.inc"

#debug concat("Rendering tree number ", str( TreeIndex, 0, 0 ), " which is ", TreesConfigArray[ TreeIndex ][ ObjectNameIndex ], ".\n" )

#if( Purpose = 0 )
	#include "../../macros/makeTreeMeshFile.inc"

	PT_CreateTreeMeshFile( concat( "newWrittenMeshes/", TreesConfigArray[ TreeIndex ][ MeshFileNameIndex ] ), 
						concat( "treesConfig/", TreesConfigArray[ TreeIndex ][ TreeConfigFileNameIndex ] ),
						TreesConfigArray[ TreeIndex ][ ObjectNameIndex ] )

	#include concat( "newWrittenMeshes/", TreesConfigArray[ TreeIndex ][ MeshFileNameIndex ] )
				
	PlaceTree( TreeIndex )

#elseif( Purpose = 1 )
	#include concat( "treesConfig/", TreesConfigArray[ TreeIndex ][ TreeConfigFileNameIndex ] )
	#include "../../macros/TOMTREE-1.5.inc"
	
	object{ TREE }
#end