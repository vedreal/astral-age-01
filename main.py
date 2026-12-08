"""Astral Age - make.fun entrypoint (standard library only).

The video is made before submission by make_video.py (run on the author's
own machine) and committed as video.mp4; this program simply hands in the
sheet of its stills, keyframes.jpg, as /output/entry.png, as the
competition requires.
"""
import os
import shutil

out = os.path.join(os.environ.get("MAKEFUN_OUTPUT_DIR", "/output"), "entry.png")
shutil.copyfile(
    os.path.join(os.path.dirname(os.path.abspath(__file__)), "keyframes.jpg"),
    out,
)
print(out)
