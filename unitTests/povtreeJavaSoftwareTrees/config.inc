#declare TreesConfigArray = array[12][3]
{
	{ "birch_mesh.inc", "birch.inc", "Birch" },
	{ "cherryTree_mesh.inc", "cherryTree.inc", "CherryTree" },
	{ "defaultTree_mesh.inc", "default.inc", "DefaultTree" },
	{ "eucalyptus_mesh.inc", "eucalyptus.inc", "Eucalyptus" },
	{ "firTree_mesh.inc", "firTree.inc", "FirTree" },
	{ "linden_mesh.inc", "linden.inc", "Linden" },
	{ "maple_mesh.inc", "maple.inc", "Maple" },
	{ "oliveTree_mesh.inc", "oliveTree.inc", "OliveTree" },
	{ "palm_mesh.inc", "palm.inc", "Palm" },
	{ "pine_mesh.inc", "pine.inc", "Pine" },
	{ "poplar_mesh.inc", "poplar.inc", "Poplar" },
	{ "willow_mesh.inc", "willow.inc", "Willow" }
}

//TreesConfig array second dimension index.
#declare MeshFileNameIndex = 0;
#declare TreeConfigFileNameIndex = 1;
#declare ObjectNameIndex = 2;//The string that matches the name of the mesh object in POVRay sdl

#macro PlaceTree( TreeNumber )
	#switch( TreeNumber )
		#case( 0 )
			object{ Birch }
			#break
		#case( 1 )
			object{ CherryTree }
			#break
		#case( 2 )
			object{ DefaultTree }
			#break
		#case( 3 )
			object{ Eucalyptus }
			#break
		#case( 4 )
			object{ FirTree }
			#break
		#case( 5 )
			object{ Linden }
			#break
		#case( 6 )
			object{ Maple }
			#break
		#case( 7 )
			object{ OliveTree }
			#break
		#case( 8 )
			object{ Palm }
			#break
		#case( 9 )
			object{ Pine }
			#break
		#case( 10 )
			object{ Poplar }
			#break
		#case( 11 )
			object{ Willow }
			#break
	#end
#end