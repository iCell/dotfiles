#!/bin/sh
# Claude Code status line: model · effort · context usage.
#
# Claude Code pipes the session state to this script as JSON on stdin and
# shows whatever it prints. `effort` is absent on models without an effort
# setting, and the context numbers are 0 until the first API response.
# Usage is measured against the model's full window (context_window_size),
# not against the auto-compact threshold that `used_percentage` reports.
exec jq -r '
  def tokens:
    if . >= 999500 then "\(. / 100000 | round / 10)M"
    elif . >= 1000 then "\(. / 1000 | round)k"
    else tostring end;
  (.context_window // {}) as $c
  | ($c.total_input_tokens // 0) as $used
  | ($c.context_window_size // 0) as $size
  | [ (.model.display_name // .model.id // "?"),
      (.effort.level // empty),
      (if $size > 0
       then "\($used | tokens)/\($size | tokens) (\($used * 100 / $size | round)%)"
       else empty end)
    ]
  | join(" · ")
'
