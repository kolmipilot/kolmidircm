#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Breaks the lock of a missile and turns it slightly off its course in a random direction.
 * Without the turn it would fly on into a helicopter that does not manoeuvre.
 * Has to run where the missile is local.
 *
 * Arguments:
 * 0: Missile <OBJECT>
 * 1: Angle to turn the missile by, in degrees <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_missile, 3] call kolmidircm_dircm_fnc_jam;
 *
 * Public: No
 */
params ["_missile", "_angle"];
TRACE_2("fnc_jam",_missile,_angle);

// Two heads can jam the same missile, only the first one turns it unless it locks on again
private _isDeflected = _missile getVariable [QGVAR(deflected), false];
if (_isDeflected && {isNull missileTarget _missile}) exitWith {};
_missile setVariable [QGVAR(deflected), true];

_missile setMissileTarget [objNull, true];

private _dir = vectorDir _missile;
private _up = vectorUp _missile;
private _roll = random 360;
private _side = (_up vectorMultiply cos _roll) vectorAdd ((_dir vectorCrossProduct _up) vectorMultiply sin _roll);

private _newDir = (_dir vectorMultiply cos _angle) vectorAdd (_side vectorMultiply sin _angle);
private _newUp = vectorNormalized ((_newDir vectorCrossProduct _up) vectorCrossProduct _newDir);

_missile setVectorDirAndUp [_newDir, _newUp];
_missile setVelocity (_newDir vectorMultiply vectorMagnitude velocity _missile);
