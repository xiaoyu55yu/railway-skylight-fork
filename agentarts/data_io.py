# -*- coding: utf-8 -*-
"""data_io.py —— 数据表列校验

同名的 CSV 存在两个版本：原始表头（序号/车间/工区…）和加工版
（task_id/no/team/unit_ids…）。指错目录时，脚本只会抛 `KeyError: 'no'`，
看不出是数据不对还是代码不对。

这里把「缺哪几列、去哪找对的」直接说清楚，五个脚本共用。
"""
from __future__ import annotations

import sys

#: 加工版表头的最小特征。原始表头没有 no / team，靠这三列就能区分。
REQUIRED_MIN = ("task_id", "no", "team")

#: 缺了不报错、但会悄悄让结论变差的列。目前只有 unit_ids：
#: 它是加工版 v1.1 新增的多值列，v1.0 的 33 列版本没有。缺了之后
#: `r.get("unit_ids") or ""` 全是空串 → unitCodes 为空 → 并行单元（列2区/
#: 列4区）漏判，冲突从 10 对掉到 5 对，而且**不抛异常**。
SOFT_REQUIRED = ("unit_ids",)


def require_columns(fieldnames, required, path) -> None:
    """缺列时给出可执行的提示，而不是 KeyError。

    硬缺列（required）→ 退出；软缺列（SOFT_REQUIRED）→ 只警告，接着跑，
    但把「哪几个数字会变差」说清楚，免得把 5 对当成真实结果。
    """
    cols = list(fieldnames or [])
    missing = [c for c in required if c not in cols]
    if missing:
        head = ", ".join(cols[:8]) + (" …" if len(cols) > 8 else "")
        raise SystemExit(
            f"\n[数据表头不对] {path}\n"
            f"  缺少列：{', '.join(missing)}\n"
            f"  实际表头：{head}\n"
            f"  这多半是原始表头版（序号/车间/工区…），脚本要的是加工版。\n"
            f"  处理：换用加工版，或用环境变量 SKYLIGHT_DATA_DIR 指向加工版目录。\n"
        )
    soft = [c for c in SOFT_REQUIRED if c not in cols]
    if soft:
        print(
            f"[警告] {path} 只有 {len(cols)} 列，缺 {'、'.join(soft)}：\n"
            f"        作业单元只能取单值 work_unit_code，并行单元（列2区/列4区）会漏判，\n"
            f"        冲突对数是 5 而不是真实的 10（真实 10 对里 6 严重 / 4 一般）。\n"
            f"        这是加工版 v1.0 的 33 列表；v1.2 的 36 列表才有 unit_ids。\n"
            f"        脚本会继续跑，别把这里的数字当结论。\n",
            file=sys.stderr,
        )
