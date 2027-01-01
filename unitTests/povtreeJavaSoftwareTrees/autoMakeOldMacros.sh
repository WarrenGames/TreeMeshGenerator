#!/bin/bash

let "TreesNumber = 12"
TreesFilesNames=( "birch" "cherryTree" "default" "eucalyptus" "firTree" "linden" \
	"maple" "oliveTree" "palm" "pine" "poplar" "willow" )

for(( It = 0 ; It < ${TreesNumber} ; ++It ))
do
	./renderSingleTree.sh "oldMacroOutput" "${TreesFilesNames[$It]}" ${It} 1
done
