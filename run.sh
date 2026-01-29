PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True uv run olmes \
  --model allenai/Olmo-3-1025-7B \
  --task gsm8k::olmes \
  --split test \
  --batch-size 2 \
  --output-dir /root/workspace/olmo3/output/ \
  --model-args '{"trust_remote_code": true, "dtype": "bfloat16"}' \
  --task-args '{ "generation_kwargs": { "temperature": 0.0, "top_p": 1.0, "max_gen_toks": 256 } }'