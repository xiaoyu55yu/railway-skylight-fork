package com.skylight.core;

import com.skylight.entity.Coordination;
import com.skylight.entity.Skylight;
import com.skylight.entity.TaskDependency;
import com.skylight.entity.WorkTask;

import java.util.*;

/**
 * 冲突检测引擎 —— 六类冲突，全部确定性算法（T1 核心，纯 Java 无框架依赖）。
 * 六类与前端契约一致：作业单元冲突 / 时长冲突 / 电气冲突 / 依赖冲突 / 配合缺失 / 天窗负责人缺失。
 * 时间统一用 LocalTime，区间/求和都是基础数据结构。
 */
public class ConflictDetector {

    /**
     * 一条作业可能同时占多个作业单元。
     *
     * <p>2026-12-03 起 work_task 多了 unit_codes（分号分隔的全量单元，如「列2区;列401区」），
     * 而 work_unit_code 只存其中一个。只读单值会把「并行单元」那一侧整片漏掉：
     * 9/23 那个窗口会从 13 对掉到 6 对，全量日计划也是同样的比例。
     *
     * <p>没回填过 unit_codes 的老库仍然退回 work_unit_code，行为与改动前一致。
     */
    static List<String> unitsOf(WorkTask t) {
        String raw = (t.unitCodes != null && !t.unitCodes.isBlank())
                ? t.unitCodes
                : t.workUnitCode;
        if (raw == null || raw.isBlank()) return Collections.emptyList();

        List<String> out = new ArrayList<>();
        for (String one : raw.split("[;；,，]")) {
            String unit = one.trim();
            if (!unit.isEmpty() && !out.contains(unit)) out.add(unit);
        }
        return out;
    }

    /**
     * ① 作业单元冲突：同一作业单元被两个及以上工区/专业同时占用。
     *
     * <p>粒度是「一对作业一张卡」，与 gold / 评测口径一致（一对一行）。
     * 同一个单元里同属一个工区的两条作业不算争用——那是同一支队伍自己的活。
     */
    public static List<Conflict> detectUnitContention(List<WorkTask> tasks) {
        Map<String, List<WorkTask>> unitTasks = new LinkedHashMap<>();
        for (WorkTask t : tasks) {
            for (String unit : unitsOf(t)) {
                unitTasks.computeIfAbsent(t.skylightId + "#" + unit, k -> new ArrayList<>()).add(t);
            }
        }

        /* 同一对作业可能同时占两个单元（列4区 + 列602区），合并到一张卡里。 */
        Map<String, List<String>> pairUnits = new LinkedHashMap<>();
        Map<String, WorkTask[]> pairTasks = new LinkedHashMap<>();

        for (Map.Entry<String, List<WorkTask>> e : unitTasks.entrySet()) {
            String unit = e.getKey().split("#", 2)[1];
            List<WorkTask> list = e.getValue();
            for (int i = 0; i < list.size(); i++) {
                for (int j = i + 1; j < list.size(); j++) {
                    WorkTask a = list.get(i);
                    WorkTask b = list.get(j);
                    if (a.workArea.equals(b.workArea)) continue;

                    int lo = Math.min(a.serialNo, b.serialNo);
                    int hi = Math.max(a.serialNo, b.serialNo);
                    String key = a.skylightId + "#" + lo + "#" + hi;

                    List<String> units = pairUnits.computeIfAbsent(key, k -> new ArrayList<>());
                    if (!units.contains(unit)) units.add(unit);
                    pairTasks.putIfAbsent(key, new WorkTask[]{a, b});
                }
            }
        }

        List<Conflict> out = new ArrayList<>();
        for (Map.Entry<String, List<String>> e : pairUnits.entrySet()) {
            String[] parts = e.getKey().split("#");
            WorkTask[] pair = pairTasks.get(e.getKey());
            String teamA = pair[0].workArea;
            String teamB = pair[1].workArea;
            int lo = Integer.parseInt(parts[1]);
            int hi = Integer.parseInt(parts[2]);

            out.add(new Conflict(
                    "作业单元冲突",
                    "作业单元【" + String.join("、", e.getValue()) + "】被 2 个工区同时占用："
                            + teamA + " 与 " + teamB + "（序" + lo + " × 序" + hi + "）",
                    "按专业主次排序，或协商更换作业单元",
                    lo + ", " + hi,
                    "high", "2.2.10"));
        }
        return out;
    }

    /**
     * ② 时长冲突：同一作业单元内各作业时长之和超过天窗时长。
     */
    public static List<Conflict> detectDurationConflict(List<WorkTask> tasks, Map<Long, Skylight> skylights) {
        Map<String, List<WorkTask>> byUnit = new LinkedHashMap<>();
        for (WorkTask t : tasks) {
            for (String unit : unitsOf(t)) {
                byUnit.computeIfAbsent(t.skylightId + "#" + unit, k -> new ArrayList<>()).add(t);
            }
        }
        List<Conflict> out = new ArrayList<>();
        for (Map.Entry<String, List<WorkTask>> e : byUnit.entrySet()) {
            long skyId = Long.parseLong(e.getKey().split("#")[0]);
            String unit = e.getKey().split("#", 2)[1];
            Skylight sky = skylights.get(skyId);
            if (sky == null) continue;
            int sum = 0;
            for (WorkTask t : e.getValue()) sum += t.duration();
            if (sum > sky.duration()) {
                out.add(new Conflict(
                        "时长冲突",
                        "作业单元【" + unit + "】作业时长之和 " + sum + " 分钟，超过天窗时长 "
                                + sky.duration() + " 分钟",
                        "压缩作业量，或将部分作业移出该天窗",
                        serials(e.getValue()),
                        "high", "2.2.1"));
            }
        }
        return out;
    }

    /**
     * ③ 电气冲突：同一作业单元内，供电停电范围与电务带电需求矛盾。
     * 逻辑已就绪，待补齐电务/供电数据后生效。
     */
    public static List<Conflict> detectElectricalConflict(List<WorkTask> tasks) {
        Map<String, List<WorkTask>> byUnit = new LinkedHashMap<>();
        for (WorkTask t : tasks) {
            for (String unit : unitsOf(t)) {
                byUnit.computeIfAbsent(t.skylightId + "#" + unit, k -> new ArrayList<>()).add(t);
            }
        }
        List<Conflict> out = new ArrayList<>();
        for (Map.Entry<String, List<WorkTask>> e : byUnit.entrySet()) {
            List<WorkTask> list = e.getValue();
            boolean hasOutage = list.stream().anyMatch(t -> t.powerScope != null && !t.powerScope.isEmpty());
            boolean hasLive = list.stream().anyMatch(t -> t.needsPower);
            if (hasOutage && hasLive) {
                out.add(new Conflict(
                        "电气冲突",
                        "作业单元【" + e.getKey().split("#", 2)[1] + "】同时存在停电范围与带电作业需求",
                        "调整作业顺序，或改用带电作业替代方案",
                        serials(list),
                        "high", "2.2.8"));
            }
        }
        return out;
    }

    /**
     * ④ 依赖冲突：作业依赖关系成环（Kahn 拓扑排序检测）。
     */
    public static List<Conflict> detectDependencyConflict(List<WorkTask> tasks, List<TaskDependency> deps) {
        Set<Long> ids = new HashSet<>();
        for (WorkTask t : tasks) ids.add(t.id);
        Map<Long, List<Long>> graph = new HashMap<>();   // 前置 -> 依赖它的任务
        Map<Long, Integer> indeg = new HashMap<>();
        for (TaskDependency d : deps) {
            graph.computeIfAbsent(d.dependsOnId, k -> new ArrayList<>()).add(d.taskId);
            indeg.merge(d.taskId, 1, Integer::sum);
            indeg.putIfAbsent(d.dependsOnId, 0);
        }
        Queue<Long> q = new ArrayDeque<>();
        for (long id : ids) if (indeg.getOrDefault(id, 0) == 0) q.add(id);
        int visited = 0;
        while (!q.isEmpty()) {
            long u = q.poll();
            visited++;
            for (long v : graph.getOrDefault(u, Collections.emptyList())) {
                if (indeg.merge(v, -1, Integer::sum) == 0) q.add(v);
            }
        }
        List<Conflict> out = new ArrayList<>();
        if (visited < ids.size()) {
            out.add(new Conflict(
                    "依赖冲突",
                    "作业依赖关系存在环（无法拓扑排序），" + (ids.size() - visited) + " 项作业陷入循环依赖",
                    "检查并断开循环依赖，明确先后顺序",
                    "见 task_dependency 表",
                    "high", "2.2.7"));
        }
        return out;
    }

    /**
     * ⑤ 配合缺失：有配合单位但未确认到场。
     */
    public static List<Conflict> detectCoordinationMissing(List<Coordination> coords) {
        List<Conflict> out = new ArrayList<>();
        for (Coordination c : coords) {
            if (c.unitName != null && !c.unitName.isEmpty() && !c.confirmed) {
                out.add(new Conflict(
                        "配合缺失",
                        "作业需「" + c.unitName + "」配合，但未确认到场",
                        "自动补齐配合通知清单，列入待确认项",
                        "任务#" + c.taskId,
                        "mid", "2.2.8"));
            }
        }
        return out;
    }

    /**
     * ⑥ 天窗负责人缺失：同一天窗涉及多个工区，但未明确主体负责人。
     */
    public static List<Conflict> detectLeaderMissing(List<WorkTask> tasks, Map<Long, Skylight> skylights) {
        Map<Long, List<WorkTask>> bySky = new LinkedHashMap<>();
        for (WorkTask t : tasks) {
            bySky.computeIfAbsent(t.skylightId, k -> new ArrayList<>()).add(t);
        }
        List<Conflict> out = new ArrayList<>();
        for (Map.Entry<Long, List<WorkTask>> e : bySky.entrySet()) {
            Set<String> areas = new LinkedHashSet<>();
            for (WorkTask t : e.getValue()) areas.add(t.workArea);
            if (areas.size() < 2) continue;
            Skylight sky = skylights.get(e.getKey());
            if (sky != null && (sky.leader == null || sky.leader.isEmpty())) {
                out.add(new Conflict(
                        "天窗负责人缺失",
                        "天窗涉及 " + areas.size() + " 个工区（" + areas + "），但未明确主体负责人",
                        "明确天窗主体单位与负责人，落实到人",
                        serials(e.getValue()),
                        "mid", "2.2.10"));
            }
        }
        return out;
    }

    private static String serials(List<WorkTask> tasks) {
        List<Integer> ss = new ArrayList<>();
        for (WorkTask t : tasks) ss.add(t.serialNo);
        Collections.sort(ss);
        return ss.toString().replace("[", "").replace("]", "");
    }
}
