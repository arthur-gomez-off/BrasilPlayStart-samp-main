#include <a_samp>


static const UPDATE_INTERVAL = 100;
static const SAMPLES = 40;
static const WARM_UP_PERIOD = 10;
static const TIMERS_PER_UPDATE = A;
static const TIMERS_INTERVAL = B;
static const TIMERS_STAGGER = 1;
static lastID;
static tick;


main() {
    SetTimer("update", UPDATE_INTERVAL, true);
}

forward update();
public update() {
    if(tick < WARM_UP_PERIOD) {
        tick += 1;
        return;
    }

    if(tick == SAMPLES + WARM_UP_PERIOD) {
        return;
    }

    for(new i; i < TIMERS_PER_UPDATE; ++i) {
        lastID = SetTimer("none", TIMERS_INTERVAL + (TIMERS_STAGGER * i), true);
    }

    printf("[%04d]: lastID: %08d tickrate: %04d", tick - WARM_UP_PERIOD, lastID, GetServerTickRate());
    tick += 1;
}