<!-- markdownlint-disable MD033 -->

<p align="center">
    <img src="./logo_kolmidircm_ca.png" width="320" alt="Logo">
</p>

<h1 align="center">kolmipilot's AH-1Z DIRCM</h1>
<p align="center">
    <a href="https://github.com/kolmipilot/kolmidircm/releases/latest">
        <img src="https://img.shields.io/badge/Version-TMP_VERSION-blue?style=flat-square" alt="kolmipilot's AH-1Z DIRCM Version">
    </a>
    <a href="https://github.com/kolmipilot/kolmidircm/issues">
        <img src="https://img.shields.io/github/issues-raw/kolmipilot/kolmidircm.svg?style=flat-square&label=Issues" alt="kolmipilot's AH-1Z DIRCM Issues">
    </a>
    <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3867637510">
        <img src="https://img.shields.io/steam/downloads/3867637510.svg?style=flat-square&label=Downloads" alt="kolmipilot's AH-1Z DIRCM Downloads">
    </a>
    <a href="https://github.com/kolmipilot/kolmidircm/blob/main/LICENSE.md">
        <img src="https://files.bistudio.com/public/05cc43a8-c3a7-4355-b138-1a6b5a557da8-1" alt="kolmipilot's AH-1Z DIRCM License">
    </a>
    <br>
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmidircm/hemtt.yml?style=flat-square&label=HEMTT" alt="HEMTT check">
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmidircm/style-check.yml?style=flat-square&label=Validate" alt="Validate tools">
</p>

<p align="center">
    <b>Requires <a href="https://github.com/CBATeam/CBA_A3/releases/latest">CBA A3</a> and <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3546703780">AH-1Z Viper</a> by Peral</b>
</p>

**kolmipilot's AH-1Z DIRCM** adds a laser jammer against IR guided missiles to Peral's AH-1Z Viper. It works like the DIRCM pod from the base game, but it is built into the airframe and takes no pylon.

Get it on the [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3867637510) or from the [GitHub releases](https://github.com/kolmipilot/kolmidircm/releases/latest).

## Features

* **Four laser heads:** They sit in the missile warning sensor housings, two on the sides of the nose and two on the tail boom. On the real helicopter the AN/AAQ-45 DAIRCM takes over the places of the AN/AAR-47 sensors.
* **Automatic:** Each head points its laser at the closest IR guided missile it sees and breaks the missile's lock after 1.5 s. The crew does not have to do anything, and it also works for AI.
* **Deflection:** A jammed missile turns 3 degrees off its course, so it also misses a helicopter that hovers or flies straight.
* **Not perfect:** By default 10 % of the missiles resist the jammer and keep their lock. The chance is a CBA setting from 0 to 100 %, decided once for each missile.
* **Same reach as the pod of the base game:** Missiles are detected within 2000 m and jammed within 1500 m.
* **IR laser:** The beams are only visible with night vision.

## Known limits

* A missile fired from close range can hit before the 1.5 s are over.
* Missiles with radar, laser or wire guidance are not affected.
* Each head works on one missile at a time, so several missiles from one direction can get through.
* Tested with one client on a dedicated server. Not yet tested with several players at once.

## For mission makers

The chance to jam a missile is in the CBA settings under **kolmipilot's AH-1Z DIRCM**. It is a server setting. At 100 % every missile the heads can lock is jammed.

Turn the system off for one helicopter:

```sqf
_helicopter setVariable ["kolmidircm_dircm_enabled", false, true];
```

Ranges, angles, lock time and deflection are in the class `kolmidircm_dircm_system` of the helicopter, in [CfgVehicles.hpp](./addons/dircm/CfgVehicles.hpp).

## Requirements

* **Arma 3:** 2.20 or later
* **CBA A3:** 3.19.0 or later
* **[AH-1Z Viper](https://steamcommunity.com/sharedfiles/filedetails/?id=3546703780)** by Peral, which itself needs [Lala Peral - Vehicle Interaction System](https://steamcommunity.com/sharedfiles/filedetails/?id=3083512801)

Everyone on a server needs the mod, and so does the server. The release contains the server key in `keys`.

## Building

Install [HEMTT](https://hemtt.dev/installation/index.html) and Arma 3 Tools, then run these commands in the project folder:

```powershell
hemtt check
hemtt build
hemtt launch
```

`hemtt check` validates the project. `hemtt build` creates a local test build in `.hemttout/build`. `hemtt launch` starts the game with the mod.

## Contributing

See the [Contributing Setup & Guidelines](./.github/CONTRIBUTING.md) and the [changelog](./CHANGELOG.md).

## Credits

The AH-1Z Viper is made by Peral. This mod contains no files from it. The jammer follows the scripts of the DIRCM pod from the base game by Bohemia Interactive.

Based on A3_Mod_Template by WOJTEK885. Includes header files from [CBA_A3](https://github.com/CBATeam/CBA_A3) and development tools derived from [ACE3](https://github.com/acemod/ACE3).

## License

kolmipilot's AH-1Z DIRCM is licensed under [APL-ND](./LICENSE.md). Some files come from other projects and keep their own licenses, see [Third-party notices](./THIRD-PARTY-NOTICES.md).
