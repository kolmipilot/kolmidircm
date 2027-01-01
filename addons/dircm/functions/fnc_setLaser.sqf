#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Turns the laser of a DIRCM head on or off on this client.
 *
 * Arguments:
 * 0: Helicopter <OBJECT>
 * 1: Head position in model space <ARRAY>
 * 2: Missile to point at, objNull turns the laser off <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_vehicle, [0.555, 5.045, -0.945], _missile] call kolmidircm_dircm_fnc_setLaser;
 *
 * Public: No
 */
params ["_vehicle", "_position", "_missile"];
TRACE_3("fnc_setLaser",_vehicle,_position,_missile);

GVAR(lasers) = GVAR(lasers) select {(_x select [0, 2]) isNotEqualTo [_vehicle, _position]};

if (isNull _vehicle || {isNull _missile}) exitWith {};

GVAR(lasers) pushBack [_vehicle, _position, _missile];

if (isNil QGVAR(drawEH)) then {
    GVAR(drawEH) = addMissionEventHandler ["Draw3D", {call FUNC(drawLasers)}];
};
