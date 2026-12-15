#!/usr/bin/env python3
"""Split the focused window along its longer side, so new windows tile
1 -> 1/2 -> 1/4 -> ... instead of lining up side by side."""
import json
import subprocess


def focused_with_parent(node, parent=None):
    if node.get("focused"):
        return node, parent
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        found = focused_with_parent(child, node)
        if found:
            return found
    return None


def retile():
    out = subprocess.run(["swaymsg", "-r", "-t", "get_tree"], capture_output=True, text=True)
    if out.returncode:
        return
    found = focused_with_parent(json.loads(out.stdout))
    if not found:
        return
    win, parent = found
    # Leave floating and fullscreen windows, and tabbed/stacked groups, alone.
    if (win["type"] != "con" or win["nodes"] or win["fullscreen_mode"]
            or not parent or parent["layout"] not in ("splith", "splitv")):
        return
    rect = win["rect"]
    want = "splitv" if rect["height"] > rect["width"] else "splith"
    if want != parent["layout"]:
        subprocess.run(["swaymsg", "-q", f"[con_id={win['id']}] {want}"])


# The subscription ends when sway exits, and this script with it.
events = subprocess.Popen(["swaymsg", "-r", "-m", "-t", "subscribe", '["window"]'],
                          stdout=subprocess.PIPE, text=True)
retile()
for line in events.stdout:
    if json.loads(line).get("change") in ("focus", "move", "floating", "close"):
        retile()
