# Roblox Studio Pro

A French-language skill for AI coding assistants working on Roblox experiences. It includes two read-only scene audits you can run without an assistant, plus small reproducible tests. No account keys, game uploads or package downloads are needed to run the audits.

**Example** — Two floor blocks occupy the same space. One uses Neon. The Studio audit prints both object paths for `COINCIDENT_BLOCK` and identifies the part using `NEON`. Move the duplicate aside, change the material and run the audit again. Nothing is deleted automatically.

[Guide français](README.fr.md) · [Skill instructions](SKILL.md) · [Verification guide](references/verification.md) · [Security](SECURITY.md)

## UI kit

[Build a HUD and menus](ui/README.md) with the included Luau module and local demo. Includes Forest, Frost and Voxel themes, a preview shop, inventory, objectives and a theme selector. The shop does not process payments. Run `lua ui/test_ui.lua` for mock checks across seven viewport sizes.

## Run an audit

**Roblox Studio** — Review [audit_studio.luau](scripts/audit_studio.luau), paste its contents into the Command Bar in Edit mode on a test place, and inspect Output. Do not ship it as a game script. It checks matching anchored blocks, Neon, invisible colliders, Bloom, shadow-casting lights and small fixed-size button candidates. Counts include stored templates. Some flags are intentional design choices.

**Blender** — Run from the repository root with a trusted scene. Use an up-to-date Blender installation. The local test used Blender 4.3.2.

```sh
blender -b --disable-autoexec scene.blend --python-exit-code 1 --python scripts/audit_blender.py
```

Look for the JSON line starting with `RBX_AUDIT`. It includes triangle counts, duplicate face candidates, degenerate geometry, missing or collapsed UVs, UVs outside the unit tile, scale warnings and material names containing Neon. Face matching uses world vertices rounded to five decimals. It misses partial overlaps and unrealized instances. A material name cannot establish the final Studio material.

## Use as a skill

Clone this repository into a folder named `roblox-studio-pro`. For a project using Codex skills, place that folder under `.agents/skills/` in your project and start a fresh session. Keep SKILL.md, references and scripts together. In other assistants, point the assistant at SKILL.md and provide access to the relevant files. Studio control requires a separate integration.

Try this request in your preferred language.

> Use $roblox-studio-pro to review my lobby. Keep the R6 rig, choose a restrained material palette and flag possible z-fighting. Show the evidence before changing any geometry.

## Run the regression checks

```sh
lua scripts/test_studio.lua
blender -b --factory-startup --disable-autoexec --python-exit-code 1 --python scripts/test_blender.py
```

The first command uses Lua 5.3 or 5.4 and **mock objects**. The second runs Blender on a disposable factory scene. Neither test runs the Roblox engine. Follow the [manual Studio scenario](references/verification.md) before relying on a check in a live project.

## Scope and contributions

The six guides cover [art](references/art.md), [level design](references/level-design.md), [gameplay](references/gameplay.md), [server state](references/server.md), [interaction](references/interaction.md) and [verification](references/verification.md). The R6 and no-Neon defaults are configurable creative choices.

Report a false positive with a minimal synthetic example, tool version, expected result and observed result. Include a regression test when changing an audit. Keep contributions independent of private games. See [Contributing](CONTRIBUTING.md).

Independent community project. No affiliation with Roblox or OpenAI. [MIT license](LICENSE).
