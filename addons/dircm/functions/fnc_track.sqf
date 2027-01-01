#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Points each DIRCM head at the closest missile it sees and breaks the missile's lock. Per frame handler.
 * Based on BIS_fnc_pylon_ECMPodTrack and BIS_fnc_pylon_ECMPodDIRCM.
 *
 * Arguments:
 * 0: Arguments <ARRAY>
 * - 0: Helicopter <OBJECT>
 * - 1: Heads <ARRAY>
 * - 2: System settings <ARRAY>
 * 1: Per frame handler ID <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [kolmidircm_dircm_fnc_track, 0.05, [_vehicle, _heads, _settings]] call CBA_fnc_addPerFrameHandler;
 *
 * Public: No
 */
params ["_args", "_pfhID"];
_args params ["_vehicle", "_heads", "_settings"];
_settings params ["_sensorAngle", "_sensorRange", "_laserAngle", "_laserRange", "_lockDuration", "_deflectAngle"];

// A missile that lost its lock stays tracked until it has flown past, it could lock on again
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

if (!isNull _vehicle) then {
    _vehicle setVariable [QGVAR(tracked), _tracked];
};

{
    _x params ["_position", "_direction", "_target", "_lockTime", "_laserOn"];

    private _headPos = _vehicle modelToWorldVisualWorld _position;
    private _headDir = _vehicle vectorModelToWorldVisual _direction;

    private _closest = objNull;
    private _closestDistance = _sensorRange;
    {
        private _missilePos = getPosWorldVisual _x;
        private _distance = _headPos vectorDistance _missilePos;
        if (_distance <= _closestDistance && {acos (_headDir vectorCos (_missilePos vectorDiff _headPos)) <= _sensorAngle}) then {
            _closest = _x;
            _closestDistance = _distance;
        };
    } forEach _tracked;

    private _newTarget = [_closest, _target] select (isNull _closest);
    private _inLaserRange = false;

    if (_newTarget in _tracked) then {
        private _toTarget = getPosWorldVisual _newTarget vectorDiff _headPos;
        _inLaserRange = vectorMagnitude _toTarget <= _laserRange;
        if (_inLaserRange && {acos (_headDir vectorCos _toTarget) > _laserAngle}) then {
            _newTarget = objNull;
            _inLaserRange = false;
        };
    } else {
        _newTarget = objNull;
    };

    private _isNewTarget = _newTarget isNotEqualTo _target;

    // The lock has to be built up again for a new target and after the target was out of range
    if (_isNewTarget || !_inLaserRange) then {
        _lockTime = CBA_missionTime + _lockDuration;
    };

    if (_inLaserRange && {CBA_missionTime >= _lockTime}) then {
        TRACE_2("jam",_forEachIndex,_newTarget);
        [QGVAR(jam), [_newTarget, _deflectAngle], _newTarget] call CBA_fnc_targetEvent;
        _lockTime = CBA_missionTime + _lockDuration;
    };

    if (_inLaserRange isNotEqualTo _laserOn || {_inLaserRange && _isNewTarget}) then {
        [QGVAR(laser), [_vehicle, _position, [objNull, _newTarget] select _inLaserRange]] call CBA_fnc_globalEvent;
    };

    _x set [2, _newTarget];
    _x set [3, _lockTime];
    _x set [4, _inLaserRange];
} forEach _heads;

if (_tracked isEqualTo []) then {
    _pfhID call CBA_fnc_removePerFrameHandler;
};
