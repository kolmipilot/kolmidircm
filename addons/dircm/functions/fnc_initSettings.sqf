#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the CBA settings. They are global, the server decides.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmidircm_dircm_fnc_initSettings;
 *
 * Public: No
 */

[
    QGVAR(jamChance), "SLIDER",
    [LLSTRING(JamChance), LLSTRING(JamChance_Tooltip)],
    "kolmipilot's AH-1Z DIRCM",
    [0, 1, 0.9, 0, true], 1
] call CBA_fnc_addSetting;
