#!/bin/bash
#This script will render 6 cherry trees images with different flowers presets 

FlowersPresets=( "BlossomMesh5" "BlossomMesh6" "BlossomMesh10" "BlossomMesh15" "BlossomMesh16" "BlossomMesh35" )

for(( It = 0 ; It < ${#FlowersPresets[@]} ; ++It ))
do
	povray +Iscene.pov +W1024 +H768 +a0.01 +am2 +r3 +Otree_"${FlowersPresets[${It}]}".png \
		Declare=Index=${It} +GFrender_${It}.povlog
done
