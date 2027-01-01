#include "script_component.hpp"

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

call FUNC(initSettings);

// Raised on the machine that owns the missile, it cannot be steered from elsewhere
[QGVAR(jam), LINKFUNC(jam)] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    GVAR(lasers) = [];
    [QGVAR(laser), LINKFUNC(setLaser)] call CBA_fnc_addEventHandler;
};
