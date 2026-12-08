# -*- coding: utf-8 -*-
"""data_io.py —— 数据表列校验

同名的 CSV 存在两个版本：原始表头（序号/车间/工区…）和加工版
（task_id/no/team/unit_ids…）。指错目录时，脚本只会抛 `KeyError: 'no'`，
看不出是数据不对还是代码不对。

这里把「缺哪几列、去哪找对的」直接说清楚，五个脚本共用。
"""
from __future__ import annotations

#: 加工版表头的最小特征。原始表头没有 no / team，靠这三列就能区分。
REQUIRED_MIN = ("task_id", "no", "team")


def require_columns(fieldnames, required, path) -> None:
    """缺列时给出可执行的提示，而不是 KeyError。"""
    cols = list(fieldnames or [])
    missing = [c for c in required if c not in cols]
    if not missing:
        return
    head = ", ".join(cols[:8]) + (" …" if len(cols) > 8 else "")
    raise SystemExit(
        f"\n[数据表头不对] {path}\n"
        f"  缺少列：{', '.join(missing)}\n"
        f"  实际表头：{head}\n"
        f"  这多半是原始表头版（序号/车间/工区…），脚本要的是加工版。\n"
        f"  处理：换用加工版，或用环境变量 SKYLIGHT_DATA_DIR 指向加工版目录。\n"
    )
