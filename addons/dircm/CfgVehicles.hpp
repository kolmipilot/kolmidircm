class CfgVehicles {
    class Heli_Attack_01_base_F;
    class Peral_AH1Z: Heli_Attack_01_base_F {
        // AN/AAQ-45 DAIRCM. Apart from deflectAngle, the values are those of the vanilla pod (PylonECMPod_01_DIRCM_base)
        class GVAR(system) {
            sensorAngle = 140; // full cone, deg
            sensorRange = 2000; // m
            laserAngle = 80; // half cone, deg
            laserRange = 1500; // m
            lockTime = 1.5; // s
            deflectAngle = 3; // deg, turn of the missile when it loses its lock

            // Lens centres and axes of the AN/AAR-47 housings on the model, which DAIRCM takes over.
            // Model space: x right, y forward, z up
            class Heads {
                class FrontLeft {
                    position[] = {-0.562, 5.045, -0.945};
                    direction[] = {-0.52, 0.854, 0};
                };
                class FrontRight {
                    position[] = {0.555, 5.045, -0.945};
                    direction[] = {0.52, 0.854, 0};
                };
                class RearLeft {
                    position[] = {-0.416, -4.601, -0.818};
                    direction[] = {-0.587, -0.81, 0};
                };
                class RearRight {
                    position[] = {0.403, -4.601, -0.818};
                    direction[] = {0.587, -0.81, 0};
                };
            };
        };

        class EventHandlers {
            class ADDON {
                incomingMissile = QUOTE(call FUNC(incomingMissile));
            };
        };
    };
};
