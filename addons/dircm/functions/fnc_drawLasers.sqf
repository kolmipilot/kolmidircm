#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Draws the lasers of all active DIRCM heads. They are only visible with night vision, like the vanilla ones.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmidircm_dircm_fnc_drawLasers;
 *
 * Public: No
 */

GVAR(lasers) = GVAR(lasers) select {alive (_x select 0) && {alive (_x select 2)}};

if (GVAR(lasers) isEqualTo []) exitWith {
    removeMissionEventHandler ["Draw3D", GVAR(drawEH)];
    GVAR(drawEH) = nil;
};

{
    _x params ["_vehicle", "_position", "_missile"];
    private _headPos = _vehicle modelToWorldVisualWorld _position;
    // No dot: a beam that is blocked by the own airframe would end in a huge glare there
    drawLaser [_headPos, _headPos vectorFromTo getPosWorldVisual _missile, [100, 0, 0], [], 0, 0.4, -1, true];
} forEach GVAR(lasers);
