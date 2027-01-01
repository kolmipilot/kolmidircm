#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes the missiles that are gone or have flown past from the tracked missiles of a helicopter.
 * A missile that lost its lock stays tracked until it has flown past, it could lock on again.
 *
 * Arguments:
 * 0: Helicopter <OBJECT>
 *
 * Return Value:
 * Missiles that are still tracked <ARRAY>
 *
 * Example:
 * _vehicle call kolmidircm_dircm_fnc_updateTracked;
 *
 * Public: No
 */
params ["_vehicle"];

if (isNull _vehicle) exitWith {[]};

private _tracked = [];
if (alive _vehicle && {local _vehicle}) then {
    _tracked = (_vehicle getVariable [QGVAR(tracked), []]) select {
        alive _x && {
            missileTarget _x isEqualTo _vehicle || {
                private _relDir = _x getRelDir _vehicle;
                _relDir <= 90 || _relDir >= 270
            }
        }
    };
};

_vehicle setVariable [QGVAR(tracked), _tracked];

_tracked
