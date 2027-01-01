#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Starts tracking an IR guided missile fired at the helicopter. IncomingMissile event handler.
 * Based on BIS_fnc_pylon_ECMPodIncoming, with heads on the airframe in place of pylon pods.
 *
 * Arguments:
 * 0: Helicopter <OBJECT>
 * 1: Ammo class <STRING>
 * 2: Firing vehicle (unused) <OBJECT>
 * 3: Instigator (unused) <OBJECT>
 * 4: Missile <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_vehicle, "M_Titan_AA", _firer, _instigator, _missile] call kolmidircm_dircm_fnc_incomingMissile;
 *
 * Public: No
 */
params ["_vehicle", "_ammo", "", "", ["_missile", objNull]];
TRACE_3("fnc_incomingMissile",_vehicle,_ammo,_missile);

if (isNull _missile || {!local _vehicle}) exitWith {};
if !(_vehicle getVariable [QGVAR(enabled), true]) exitWith {};
if (getNumber (configFile >> "CfgAmmo" >> _ammo >> "irLock") <= 0) exitWith {};

// Rolled once per missile. The heads try again and again, a roll for each try would end up close to 100 %
if (isNil {_missile getVariable QGVAR(resists)}) then {
    _missile setVariable [QGVAR(resists), random 1 >= GVAR(jamChance)];
};

private _tracked = _vehicle getVariable [QGVAR(tracked), []];
private _isRunning = _tracked isNotEqualTo [];
_tracked pushBackUnique _missile;
_vehicle setVariable [QGVAR(tracked), _tracked];

if (_isRunning) exitWith {};

private _config = configOf _vehicle >> QGVAR(system);

// Target, lock time and laser state change while tracking
private _heads = ("true" configClasses (_config >> "Heads")) apply {
    [getArray (_x >> "position"), vectorNormalized getArray (_x >> "direction"), objNull, 0, false]
};

private _settings = [
    getNumber (_config >> "sensorAngle") / 2,
    getNumber (_config >> "sensorRange"),
    getNumber (_config >> "laserAngle"),
    getNumber (_config >> "laserRange"),
    getNumber (_config >> "lockTime"),
    getNumber (_config >> "deflectAngle")
];

[LINKFUNC(track), 0.05, [_vehicle, _heads, _settings]] call CBA_fnc_addPerFrameHandler;
