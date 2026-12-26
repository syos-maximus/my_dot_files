#!/bin/bash
hyprctl keyword monitor "DP-1,3440@164.9,0x0,1,cm,auto,vrr,2"
hyprctl eval 'hl.monitor({ output = "DP-1", disabled = true })'
sleep 1.5
hyprctl eval 'hl.monitor({
    output   = "DP-1",
    mode     = "3440x1440@164.90",
    position = "0x0",
    scale    = 1,
    supports_hdr = 0,
    vrr = 2,
    disabled = false,
})'
