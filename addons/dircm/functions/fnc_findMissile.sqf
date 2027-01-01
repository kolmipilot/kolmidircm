#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the closest missile in the sensor cone of a DIRCM head.
 *
 * Arguments:
 * 0: Head position, ASL <ARRAY>
 * 1: Head direction <ARRAY>
 * 2: Missiles <ARRAY>
 * 3: Sensor range in meters <NUMBER>
 * 4: Half angle of the sensor cone in degrees <NUMBER>
 *
 * Return Value:
 * Closest missile, objNull if there is none <OBJECT>
 *
 * Example:
 * [_headPos, _headDir, _missiles, 2000, 70] call kolmidircm_dircm_fnc_findMissile;
 *
 * Public: No
 */
params ["_headPos", "_headDir", "_missiles", "_range", "_angle"];

private _closest = objNull;
private _closestDistance = _range;

{
    private _toMissile = getPosWorldVisual _x vectorDiff _headPos;
    private _distance = vectorMagnitude _toMissile;
    if (_distance <= _closestDistance && {acos (_headDir vectorCos _toMissile) <= _angle}) then {
        _closest = _x;
        _closestDistance = _distance;
    };
} forEach _missiles;

_closest
