# FoldVec 加密发行快照（v0.1.2）

**FoldVec（折维方阵 / UKA core）：experimental, additive, non-authoritative fuzzy-math SDK。**

本仓库发布加密源码包。请通过原授权渠道取得发行口令。

## 本次更新（v0.1.2）

- 只核对执行状态时，返回「部分验证 · 数值未验证」。可信度由实际通过和失败的检查项推导。
- 同一线性案例只核对状态得 0.685，状态和数值都核对通过得 0.860。缺失的输出字段无法通过显式空值检查。
- `pilot` 和 `evaluate_case` 共用候选校验。仅有规格的候选返回 `spec_only`，批量选择在执行前校验。
- 完整 SDK 文档位于解包目录中的 `docs/SDK.md`。详见 [发行说明](CHANGELOG.md)。

## 可信度代数

```text
C = clamp01(0.35*E + 0.35*V + 0.20*S + 0.10*K - P)
```

| 场景 | C | 等级 |
|---|---:|---|
| 计算成功但无 oracle（单案例） | 0.5575 | low |
| 只核对状态通过（单案例） | 0.685 | medium |
| 状态和数值均通过（单案例） | 0.860 | medium（scope-capped） |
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
