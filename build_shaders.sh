#!/usr/bin/env bash

qsb \
    --glsl 440 \
    --hlsl 50 \
    --msl 12 \
    -o ./widgets/shaders/tint.frag.qsb \
    ./widgets/shaders/tint.frag
