# METRIC8 — discontinued

The maintainer retired METRIC8, NoTHX and RangeCheck because other addons cover the needed workflows. Revisit only on explicit request for an unmet need. CampCant continues separately. This repository preserves its prior public history. The independent gathering database was never enrolled and remains outside this decision.

## Recovery and evidence

The installed inventories were compared by Git blob ID against pinned GitHub files. All 13 original files matched. No credentials, player data, settings or new packages were added. Existing distributions remain historical. No new tests or releases accompanied closeout.

| Project | Preserved work | Evidence and limitations |
| --- | --- | --- |
| NoTHX 0.1.0 | [Three installed files](https://github.com/sumatkn/METRIC8/tree/fa7217a2ff99833e51ede12c0fec1215e7dfc5ca/addons/nothx/src/METRIC8_NoTHX) and [Phase 1 checks](https://github.com/sumatkn/METRIC8/tree/9454dddeea76b16d77da8d495a04a832a7c72ffe/addons/nothx) | Maintainer confirmed the addon in game. [Regression CI](https://github.com/sumatkn/METRIC8/actions/runs/51872673855) passed. PR #6 retained unmerged on `backup/nothx-phase1`. |
| RangeCheck 0.1.7-dev | [Six installed files and project notes](https://github.com/sumatkn/METRIC8/tree/5b86de59ce72f30474d9f761e16cf31be3441ef0/addons/rangecheck) on `backup/rangecheck-0.1.7-dev` | A preview worked in game. No claim of per-class coverage. Estimates are not exact distances. Main contains the earlier requirements scaffold. |
| CampCant 0.1.6 | [Four installed files and distribution](https://github.com/sumatkn/METRIC8/tree/fa7217a2ff99833e51ede12c0fec1215e7dfc5ca/addons/campcant) | Active separately with the same folder and account-wide settings. This suite copy is historical. |
| Suite | [Packaging draft](https://github.com/sumatkn/METRIC8/tree/9fca497131b72df0a61ce91003c92ff9a861e42f) on `backup/suite-packaging` | PR #3 retained unmerged. No live publication verified. |

The earlier local workspace and historical tests were preserved separately in a private backup. The local RangeCheck 0.1.0-dev fixtures predate the installed build.

## Reuse candidates

- NoTHX — Review the localized alert guard, post-hook, account-wide opt-out and mock fixtures for future filters. Recheck Blizzard_MicroMenu and HelpTip behavior before reuse.
- RangeCheck — Consider Profiles.lua, Range.lua, Icon.lua and Themes.lua for separating probes, explicit unknown states and presentation. Validate restricted results on the target client. Preserve account and character scope.
- Suite — Consider the per-addon ZIP inventory and isolated packaging matrix for a future multi-addon repository. Treat release selection as experimental.

Keep the original license and attribution constraints. Validate each candidate with its intended consumer before reuse.
