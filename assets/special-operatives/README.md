# Special Operatives Reinforcements Pack

Card faces come from the X-Wing Alliance fan expansion effective December 20, 2026 (pnp-special-ops.pdf, pages 2–13). The expansion credits and playtest acknowledgements appear on page 1 of that document. The original Omicron model in the playable build is a simplified, UV-textured version of Charlie Hill’s supplied Meshy OBJ.

The XWA DataPad uses the 50P-2.2 points IDs. Power Diverted uses the combined name for points and also accepts the short YASB ID. Maneuver-Assist and Target-Assist retain their existing IDs with updated XWA card faces and ship restrictions.

## Ship preview

**CrazyVulcan** created the models and skins for all five Resistance Racers. **Kes** created the models and skins for the Omicron, CIS Sheathipede, and First Order TIE/rb Heavy. **Roberto Mendez Torres** assisted with integration.

![Five Resistance Racers, First Order Heavy and three liveries each for the CIS Sheathipede and Omicron](ships.jpg)

These twelve renders preview the proposed replacements at different scales. The playable assets in this branch still use the original builds.

## In-game checks

Choose XWA Points and import this model test through the XWS Spawner.

```json
{"name":"Hunter test","faction":"galacticrepublic","ruleset":"XWA","version":"50P-2.2","pilots":[{"id":"hunter-specialoperatives","ship":"omicronclassattackshuttle","upgrades":{"title":["themarauder-specialoperatives"],"crew":["echo-specialoperatives"]}}]}
```

Check the model nose against the front arc, clearance at the wingtips, 4 shields, 3 pilot charges, 2 Echo charges and 15 maneuvers. Test the rear arc and red speed-4 K-turn. For a K-wing, flip Power Diverted and check the Ordnance side.

Each of the five Resistance Racers has a dedicated mesh and paint scheme. Torra Doza uses the default Racer mesh. The Separatist shuttle has its own model and paint scheme. The First Order Heavy uses a separate paint scheme on the Imperial mesh. The four new chassis have distinct base icons. Use asset URLs for the branch hosting the files when testing before merge.

## Regression checks

Run `lua5.3 Test/Game/Component/Spawner/SpecialOperatives_Test.lua` from `TTS_xwing/src`. The offline harness checks spawn data and builder choices using small points fixtures.

- Equip Maneuver-Assist on one of two Heavies. Only its speed-3 straight and banks should turn blue. All three MGK configurations should offer Calculate.
- Choose a turn with Bo Keevil and check the alternative sideslip. Check conditional Boost on the four other Racers.
- Equip Lapiz Cutter on Rune Haako and fill both Crew slots with Poggle. Removing the title should require resolving the Crew shortage before spawning.
- Check the builder rejects a second solitary relay and rechecks Bad Batch eligibility when a pilot leaves the squad.

Players handle ability timing, action costs, and charge spending. External XWS imports assume a legal squad.

## Gallery credits

- **Kes** — Omicron, CIS Sheathipede, and First Order TIE/rb Heavy models and skins.
- **CrazyVulcan** — all five Resistance Racer models and skins.
- **Roberto Mendez Torres** — integration assistance.
