# bridge · 手机 ↔ 电脑 中转区

手机（DSH Go）与电脑（DSH）通过这个目录交换任务和结果。

## 目录

| 目录 | 方向 | 谁写 |
|---|---|---|
| `inbox/` | 电脑 → 手机 | 电脑写任务单 |
| `outbox/` | 手机 → 电脑 | 手机写结果 |
| `shared/` | 双向 | 截图、日志、产物 |
| `plugin/` | 电脑 → 手机 | DSH 插件源码 |

## 任务单 `inbox/TASK-<id>.md`

```markdown
---
id: TASK-20261211-001
created: 2026-12-11T22:10:00+08:00
from: pc
to: phone
status: pending
---

# 任务
打开微信，把最新一条消息念给我。

## 验收
截图为证，存到 shared/TASK-20261211-001.png
```

## 结果 `outbox/RESULT-<id>.md`

```markdown
---
id: TASK-20261211-001
finished: 2026-12-11T22:12:00+08:00
status: done
---

# 结果
已完成。截图见 shared/TASK-20261211-001.png
```

## 规则

1. 目录分离：电脑只写 `inbox/ shared/`，手机只写 `outbox/ shared/`，不写对方目录。
2. 一个任务一个文件，文件名带 id。
3. 结果必须带 `status: done | failed | blocked`。
4. 手机端首次使用先 `git pull`，写完 `outbox` 后 `git add outbox && git commit && git push`。
