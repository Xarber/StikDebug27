# Active tasks

| ID | Request and priority | State | Evidence and next action |
| --- | --- | --- | --- |
| SD27-20261221-01 | Sync the fork with upstream and publish a new stable build | Implemented | Merged upstream `a70698f` into the fork, retaining command targets, the idevice build and the AltSource. Local source checks passed. Run the existing Xcode 27 workflow for version 3.4.0, then verify the published IPA, checksums and the stable version in the AltSource. |

The sync updates connection diagnostics, developer images, location sessions and the Keep Alive Live Activity. The fork uses the selected device and pairing file for direct tunnels, and routes StikServer commands through the server. Device selection invalidates the previous connection and its cached developer image. The fork's Swift unit test target remains available in the shared Xcode scheme.

Verification covers Swift parsing, the project and scheme structure, app and widget property lists, workflow YAML, and the five existing release automation tests. The iPhone SDK is unavailable locally. Xcode archive validation, physical device behavior, release assets and updated AltSource are pending.
