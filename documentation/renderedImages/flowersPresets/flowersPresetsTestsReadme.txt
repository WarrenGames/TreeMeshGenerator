The 'makeTreeMeshFile.inc' contains 6 flowers presets:
BlossomMesh5
BlossomMesh6
BlossomMesh10
BlossomMesh15
BlossomMesh16
BlossomMesh35

To use one of them just declare the name with an arbitrary value, for example:
#declare BlossomMesh5 = 1;
in the tree 'configuration file' you will later pass as second parameter to the macro:
'#macro PT_CreateTreeMeshFile( PT_MeshFileName, PT_TreeConfigFile, PT_TreePrefix )'

Then run the main macro to generate the tree. A warning though, the value BLOSSOMS
must be superior or equal to 1. If BLOSSOMS equals 0 , the blossoms generation steps
will be ignored.