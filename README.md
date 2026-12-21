# FoldVec??????

**Multi-domain fuzzy algebra SDK / structure kernel (experimental, non-authoritative)**

FoldVec ????????????? SDK???????? + ??/?? + ????????????????????????????/??/???-lite ??????????????????/???/? case ??????? HTTP ??????? SDK ????? SaaS ???

> ????????? **?????**?AES-256-GCM + PBKDF2-SHA256????????????????????

## ???FoldVec / UKA core?

```text
﻿FoldVec MENU (UKA core / experimental / non-authoritative)
cases=318 mechanisms=60 domains=8 adapters=6/8
boundaries: ready_for_blind_test=false ready_for_scoring=false complete_candidate_interpreters=0

DOMAINS (select one with --domain or SDK pilot(mechanisms=[...]))
- relation_topology: cases=44 mechanisms=6 supported=44 candidates=CA.relation-v0
  - pair_compose (cases=12, support=CA.relation-v0)
  - interval_relation (cases=4, support=CA.relation-v0)
  - graph_metrics (cases=8, support=CA.relation-v0)
  - topology_glue (cases=12, support=CA.relation-v0)
  - identity_lineage (cases=4, support=CA.relation-v0)
  - noncommutative_product (cases=4, support=CA.relation-v0)
- transform_dynamics: cases=47 mechanisms=9 supported=32 candidates=CA.transformation-v0
  - linear_map (cases=8, support=CA.transformation-v0)
  - continuous_dynamics (cases=8, support=CA.transformation-v0)
  - deformation (cases=5, support=none)
  - accumulate_decay (cases=4, support=CA.transformation-v0)
  - discrete_dynamics (cases=4, support=CA.transformation-v0)
  - diffusion_gradient (cases=4, support=CA.transformation-v0)
  - trajectory (cases=4, support=CA.transformation-v0)
  - wave (cases=5, support=none)
  - field (cases=5, support=none)
- constraint_fuzzy_logic: cases=24 mechanisms=4 supported=24 candidates=CA.constraint-v0
  - constraint_filter (cases=8, support=CA.constraint-v0)
  - nonclassical_logic (cases=8, support=CA.constraint-v0)
  - deontic_conflict (cases=4, support=CA.constraint-v0)
  - fuzzy_sequence_similarity (cases=4, support=CA.constraint-v0)
- information_resource: cases=21 mechanisms=3 supported=21 candidates=CA.information-v0
  - prob_update (cases=8, support=CA.information-v0)
  - code_transform (cases=9, support=CA.information-v0)
  - resource_ledger (cases=4, support=CA.information-v0)
- order_process: cases=32 mechanisms=5 supported=32 candidates=CA.process-v0
  - coarse_grain (cases=4, support=CA.process-v0)
  - thermo_entropy (cases=4, support=CA.process-v0)
  - occlusion_viewpoint (cases=4, support=CA.process-v0)
  - sequence_align (cases=8, support=CA.process-v0)
  - game_payoff (cases=12, support=CA.process-v0)
- coupling_generative: cases=32 mechanisms=8 supported=32 candidates=CA.coupling-v0
  - immune_binding (cases=4, support=CA.coupling-v0)
  - aesthetic_tension (cases=4, support=CA.coupling-v0)
  - music_phase (cases=4, support=CA.coupling-v0)
  - contact_force (cases=4, support=CA.coupling-v0)
  - growth_rule (cases=4, support=CA.coupling-v0)
  - ecology_cycle (cases=4, support=CA.coupling-v0)
  - imagination_compose (cases=4, support=CA.coupling-v0)
  - institutional_rule (cases=4, support=CA.coupling-v0)
- signal_field_control: cases=94 mechanisms=19 supported=12 candidates=CA.transformation-v0
  - phase_transition (cases=5, support=none)
  - self_organization (cases=5, support=none)
  - active_sensing (cases=5, support=none)
  - self_reference (cases=5, support=none)
  - body_frame (cases=4, support=CA.transformation-v0)
  - reaction (cases=5, support=none)
  - propagation (cases=5, support=none)
  - control (cases=5, support=none)
  - learning (cases=5, support=none)
  - memory (cases=5, support=none)
  - attention (cases=5, support=none)
  - counterfactual (cases=5, support=none)
  - meta_rule (cases=5, support=none)
  - adaptation_rule (cases=4, support=CA.transformation-v0)
  - evolution_step (cases=4, support=none)
  - feedback_homeostasis (cases=4, support=CA.transformation-v0)
  - mixture (cases=5, support=none)
  - perception_response (cases=8, support=none)
  - haptic (cases=5, support=none)
- composition: cases=24 mechanisms=6 supported=8 candidates=CA.transformation-v0
  - compose_feedback_threshold (cases=4, support=CA.transformation-v0)
  - compose_coupled_invariants (cases=4, support=CA.transformation-v0)
  - compose_intervention_learning (cases=4, support=none)
  - compose_attention_memory (cases=4, support=none)
  - compose_iteration_meta_rule (cases=4, support=none)
  - compose_diffusion_growth (cases=4, support=none)

CANDIDATES (select one with --candidate or SDK candidate_ids=[...])
- CA.relation-v0 [specification_only] cases=44 mechanisms=6
  mechanisms: graph_metrics, identity_lineage, interval_relation, noncommutative_product, pair_compose, topology_glue
- CA.transformation-v0 [specification_only] cases=52 mechanisms=11
  mechanisms: accumulate_decay, adaptation_rule, body_frame, compose_coupled_invariants, compose_feedback_threshold, continuous_dynamics, diffusion_gradient, discrete_dynamics, feedback_homeostasis, linear_map, trajectory
- CA.constraint-v0 [specification_only] cases=24 mechanisms=4
  mechanisms: constraint_filter, deontic_conflict, fuzzy_sequence_similarity, nonclassical_logic
- CA.generative-v0 [specification_only] cases=0 mechanisms=0
- CA.process-v0 [specification_only] cases=32 mechanisms=5
  mechanisms: coarse_grain, game_payoff, occlusion_viewpoint, sequence_align, thermo_entropy
- CA.information-v0 [specification_only] cases=21 mechanisms=3
  mechanisms: code_transform, prob_update, resource_ledger
- CA.coupling-v0 [specification_only] cases=32 mechanisms=8
  mechanisms: aesthetic_tension, contact_force, ecology_cycle, growth_rule, imagination_compose, immune_binding, institutional_rule, music_phase
- CA.hybrid-v0 [specification_only] cases=0 mechanisms=0

Examples:
  python -m uka -menu
  python -m uka -menu --domain constraint_fuzzy_logic
  python -m uka.menu --candidate CA.constraint-v0
  python -m uka.menu --format json
```

## SDK / SaaS ?????????

```powershell
python -m unittest discover -s tests -t . -q
python -m uka -menu
python -m uka menu --domain constraint_fuzzy_logic
python -m uka.competition.runner --only pilot --candidate CA.constraint-v0
python -m uka serve --host 127.0.0.1 --port 8787
```

```python
from uka import FoldVec  # or UKA
u = FoldVec()
u.menu(domain="constraint_fuzzy_logic")
u.pilot(candidate_ids=["CA.constraint-v0"])
u.evaluate_case("CA.constraint-v0", case)
u.typed_search(mechanisms=["nonclassical_logic"])
u.sensitivity(checks=["fuzzy_and_perturbation"])
```

HTTP???/SaaS ?????????
- `GET /menu?domain=...&candidate=...`
- `POST /pilot`  `{"candidate_ids":["CA.constraint-v0"],"mechanisms":[...]}`
- `POST /eval-case` `{"candidate_id":"CA.constraint-v0","case":{...}}`
- `POST /typed-search` / `POST /sensitivity`

## ??

??????????????????????? `Documents\FoldVec-archive-password.txt`??????

Python????? `cryptography`??
```powershell
python decrypt.py --input foldvec-source.zip.enc.json --output foldvec-source.zip --password "<PASSWORD>"
Expand-Archive -Path foldvec-source.zip -DestinationPath .oldvec-src
```

PowerShell????? AesGcm ? .NET/PowerShell 7+??
```powershell
./decrypt.ps1 -InputFile foldvec-source.zip.enc.json -OutputZip foldvec-source.zip
```

## ??????
- ??? / ????non-authoritative??????????????????????????
- ??? development-corpus ?? smoke/finite checks?`ready_for_blind_test=false`?`ready_for_scoring=false`?`complete_candidate_interpreters=0`?
- 318 case assumptions ?? owner ???? withheld blind cases?
- ? fuzzy-math/??/calculus-lite + ?????????????/???????

## License / Status
Experimental research SDK snapshot (encrypted distribution).
