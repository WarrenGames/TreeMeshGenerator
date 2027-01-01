#!/bin/bash
# 1st parameter is tree index
# 2nd parameter: purpose: 0 means rendering with new macros ; 1 is for older maxcro TOMTREE-1.5.inc

povray +Iscene.pov +W1024 +H768 +a0.01 +am2 +r3 +OnewMacrosOutput/palm.png +K${1} +GFpalm_rendering.povlog Declare=Purpose=${2}