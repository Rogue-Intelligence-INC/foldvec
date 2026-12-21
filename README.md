# FoldVec 加密发行快照（v0.1.1）

**FoldVec（折维方阵 / UKA core）：experimental, additive, non-authoritative fuzzy-math SDK。**

本仓库只发布**加密源码包**。归档使用 AES-256-GCM + PBKDF2-SHA256；密码保存在本机 `C:\Users\jouly\Documents\FoldVec-archive-password.txt`，不在仓库中。

## 本次更新（v0.1.1）

1. `/eval-case` 不再把“计算成功”误报为“验证通过”：无 oracle 时返回 `verification_summary.status=not_verified_no_oracle`、`all_declared_checks_pass=null`。
2. 统一输入/拒绝契约：fuzzy 值域 `[0,1]`，约束字段缺失、未知算子、spec-only 候选均返回结构化错误。
3. SDK / CLI / HTTP 统一输出 `execution_status`、`verification_summary`、`credibility`（含分数、因子、公式、参考表）。
4. 新增开发 holdout 风格有限检查（明确 `development_only_not_blind`），修复 README / SDK 文档中文损坏与不可运行示例。

## 可信度代数

```text
C = clamp01(0.35*E + 0.35*V + 0.20*S + 0.10*K - P)
```

| 场景 | C | 等级 |
|---|---:|---|
| 计算成功但无 oracle（单案例） | 0.5575 | low |
| 计算成功但无 oracle（开发子集） | 0.5775 | low |
| 开发子集 oracle 全通过 | 0.88 | medium（scope-capped） |
| 开发子集 oracle 失败 | 0.53 | low |
| 盲测范围 oracle 全通过 | 1.0 | high |
| 无效输入 | 0.0075 | very_low |

这是开发诊断分数，不是概率、证明或权威结论。完整参考表在每个 `credibility` 响应的 `reference.examples` 中。

## 菜单摘要

```text
FoldVec MENU (UKA core / experimental / non-authoritative)
cases=318 mechanisms=60 domains=8 adapters=6/8 spec_only=2
boundaries: ready_for_blind_test=false ready_for_scoring=false complete_candidate_interpreters=0
```

`CA.generative-v0` / `CA.hybrid-v0` 为 `spec_only`：有规格、无可执行适配器；选择它们返回结构化 `blocked` 错误，而不是空结果。

完整菜单见 `MENU.txt`。

## 解密 / 安装

Python（需要 `cryptography`）：

```powershell
python decrypt.py --input foldvec-source.zip.enc.json --output foldvec-source.zip --password "<PASSWORD>"
Expand-Archive -Path foldvec-source.zip -DestinationPath .\foldvec-src
cd foldvec-src\foldvec
python -m unittest discover -s tests -t . -q
python -m pip wheel . --no-deps --wheel-dir .
```

PowerShell 7+：

```powershell
./decrypt.ps1 -InputFile foldvec-source.zip.enc.json -OutputZip foldvec-source.zip
```

## SDK / HTTP 摘要

```python
from uka import FoldVec

u = FoldVec()
u.menu(domain="constraint_fuzzy_logic")
u.pilot(candidate_ids=["CA.constraint-v0"])
u.development_holdout(stride=7)

case = u.inventory()["cases"][0]
out = u.evaluate_case("CA.relation-v0", case)
print(out["execution_status"], out["verification_summary"]["status"], out["credibility"]["score"])
```

```powershell
python -m uka serve --host 127.0.0.1 --port 8787
```

- `GET /health`
- `GET /menu?domain=...&candidate=...`
- `POST /pilot`
- `POST /eval-case`
- `POST /typed-search`
- `POST /sensitivity`

## 边界

- 非权威：无答案/执行权限；无一般证明或合成声明。
- 开发语料子集 smoke / finite checks only。
- 318 个案例假设仍待 owner 确认；没有 withheld blind cases。
- `ready_for_blind_test=false`，`ready_for_scoring=false`，`complete_candidate_interpreters=0`。
- 不分发原始/受限语料。

## License / Status

Experimental research SDK snapshot (encrypted distribution).
