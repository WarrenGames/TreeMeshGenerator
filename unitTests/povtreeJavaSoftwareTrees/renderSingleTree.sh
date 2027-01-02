#!/bin/bash
# 1st parameter: rendered image output directory.
# 2nd parameter: file name without extension ( for both rendered image and log file ).
# 3rd parameter: tree index
# 4th parameter: rendering purpose ( '0' uses new macro 'makeTreeMeshFile.inc' whereas '1' uses Tom Aust's and Gena Obukhov's 'TOMTREE-1.5.inc' ).


povray3.7 +Iscene.pov +W1024 +H768 +a0.01 +am2 +r3 +O${1}/${2}.png +K${3} +GF${2}_rendering.povlog Declare=Purpose=${4}