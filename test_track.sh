#!/bin/bash
cd "$(dirname "$0")"

export PYTORCH_ENABLE_MPS_FALLBACK=1

exec uv run --no-sync tracklab -cn soccernet \
  dataset=video \
  "dataset.video_path=/Users/eddiemartinez/Projects/menomonie-girls-hs/soccer-analyst/data/videos/Menomonie High School vs Wausau East High School Womens Varsity Soccer - Tactical.mp4" \
  dataset.eval_set=val \
  eval_tracking=False \
  test_tracking=True \
  engine.num_workers=0 \
  '++dataset.nframes=50' \
  "pipeline=[bbox_detector,reid,track,pitch,calibration,tracklet_agg,team,team_side]" \
  "modules.tracklet_agg.cfg.attributes=[role]" \
  "visualization.cfg.save_videos=False" \
  2>&1 | tee /tmp/tracklab_debug.log
