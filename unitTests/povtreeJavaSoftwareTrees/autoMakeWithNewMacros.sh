#!/bin/bash

let "TreesNumber = 12"
TreesFilesNames=( "birch" "cherryTree" "default" "eucalyptus" "firTree" "linden" \
	"maple" "oliveTree" "palm" "pine" "poplar" "willow" )

for(( It = 0 ; It < ${TreesNumber} ; ++It ))
do
	./renderSingleTree.sh "newMacrosOutput" "${TreesFilesNames[$It]}" ${It} 0
done

