//by rjjj & audifan00


#if defined _KveH_included
	#endinput
#endif
#define _KveH_included

#define Neon_Azul ((5))
#define Neon_Vermelho ((6))
#define Neon_Verde ((7))
#define Neon_Branco ((8))
#define Neon_Rosa ((9))
#define Neon_Amarelo ((10))


enum neon_i
{
	Carro_cor,
	Carro_Neon1,
	Carro_Neon2,
	Carro_Xenon1,
	Carro_Xenon2,
	Carro_Xenon3,
	Carro_Xenon4,
};
new VehicleNeon[MAX_VEHICLES][neon_i];



stock SetVehicleNeon(vehicleid, cor, bool:status){
	if(!status) return ResetVehicleNeon(vehicleid);
	if(cor == Neon_Azul)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Azul;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18648,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18648,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	else if(cor == Neon_Vermelho)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Vermelho;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18647,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18647,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	else if(cor == Neon_Verde)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Verde;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18649,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18649,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	else if(cor ==  Neon_Branco)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Branco;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18652,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18652,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	else if(cor == Neon_Rosa)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Rosa;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18651,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18651,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	else if(cor == Neon_Amarelo)
	{
	    VehicleNeon[vehicleid][Carro_cor] = Neon_Amarelo;
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	    VehicleNeon[vehicleid][Carro_Neon1] = CreateDynamicObject(18650,0,0,0,0,0,0);
	    VehicleNeon[vehicleid][Carro_Neon2] = CreateDynamicObject(18650,0,0,0,0,0,0);
 		AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon1], vehicleid, -0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	 	AttachDynamicObjectToVehicle(VehicleNeon[vehicleid][Carro_Neon2], vehicleid, 0.8, 0.0, -0.70, 0.0, 0.0, 0.0);
	}
	return 1;
}

stock SetVehicleXenon(vehicleid, cor){
	
    if (VehicleNeon[vehicleid][Carro_Xenon1] == 0)
		VehicleNeon[vehicleid][Carro_Xenon1] = -1;
    if (VehicleNeon[vehicleid][Carro_Xenon2] == 0)
		VehicleNeon[vehicleid][Carro_Xenon2] = -1;
    if (VehicleNeon[vehicleid][Carro_Xenon3] == 0)
		VehicleNeon[vehicleid][Carro_Xenon3] = -1;
    if (VehicleNeon[vehicleid][Carro_Xenon4] == 0)
		VehicleNeon[vehicleid][Carro_Xenon4] = -1;
	
	if(cor == Neon_Azul)
	{
 		DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon2]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon3]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon4]);
     	VehicleNeon[vehicleid][Carro_Xenon1] = CreateDynamicObject( 19298,0,0,0,0,0,0 );
      	VehicleNeon[vehicleid][Carro_Xenon2] = CreateDynamicObject( 19298,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon3] = CreateDynamicObject( 19298,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon4] = CreateDynamicObject( 19298,0,0,0,0,0,0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon1], vehicleid, 0.0, 3.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon2], vehicleid, 0.0, 5.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon3], vehicleid, 0.0, 6.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon4], vehicleid, 0.0, 7.0, -0.8, 0.0, 0.0, 0.0 );
	}
	else if(cor == Neon_Vermelho)
	{
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon2]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon3]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon4]);
     	VehicleNeon[vehicleid][Carro_Xenon1] = CreateDynamicObject( 19296,0,0,0,0,0,0 );
      	VehicleNeon[vehicleid][Carro_Xenon2] = CreateDynamicObject( 19296,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon3] = CreateDynamicObject( 19296,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon4] = CreateDynamicObject( 19296,0,0,0,0,0,0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon1], vehicleid, 0.0, 3.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon2], vehicleid, 0.0, 5.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon3], vehicleid, 0.0, 6.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon4], vehicleid, 0.0, 7.0, -0.8, 0.0, 0.0, 0.0 );
	}
	else if(cor == Neon_Verde)
	{
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon1]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon2]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon3]);
	    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon4]);
     	VehicleNeon[vehicleid][Carro_Xenon1] = CreateDynamicObject( 19297,0,0,0,0,0,0 );
      	VehicleNeon[vehicleid][Carro_Xenon2] = CreateDynamicObject( 19297,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon3] = CreateDynamicObject( 19297,0,0,0,0,0,0 );
       	VehicleNeon[vehicleid][Carro_Xenon4] = CreateDynamicObject( 19297,0,0,0,0,0,0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon1], vehicleid, 0.0, 3.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon2], vehicleid, 0.0, 5.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon3], vehicleid, 0.0, 6.0, -0.8, 0.0, 0.0, 0.0 );
        AttachDynamicObjectToVehicle( VehicleNeon[vehicleid][Carro_Xenon4], vehicleid, 0.0, 7.0, -0.8, 0.0, 0.0, 0.0 );
	}
	return 1;
}

stock RemoveVehicleXenon(vehicleid) {

   	DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon1]);
    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon2]);
    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon3]);
    DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Xenon4]);
    VehicleNeon[vehicleid][Carro_Xenon1] = -1;
    VehicleNeon[vehicleid][Carro_Xenon2] = -1;
    VehicleNeon[vehicleid][Carro_Xenon3] = -1;
    VehicleNeon[vehicleid][Carro_Xenon4] = -1;
}

stock GetVehicleNeon(vehicleid){
	return VehicleNeon[vehicleid][Carro_cor];
}

stock ResetVehicleNeon(vehicleid){
	DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon1]);
 	DestroyDynamicObject(VehicleNeon[vehicleid][Carro_Neon2]);
	VehicleNeon[vehicleid][Carro_cor] = 0;
	return 1;
}

static ModName[][64] = {
	{"Pro Spoiler"},
	{"Win Spoiler"},
	{"Drag Spoiler"},
	{"Alpha Spoiler"},
	{"Champ Scoop Hood"},
	{"Fury Scoop Hood"},
	{"Roof Scoop"},
	{"Right Sideskirt"},
	{"5x Nitro"},
	{"2x Nitro"},
	{"10x Nitro"},
	{"Race Scoop Hood"},
	{"Worx Scoop Hood"},
	{"Round Fog Lamps"},
	{"Champ Spoiler"},
	{"Race Spoiler"},
	{"Worx Spoiler"},
	{"Left Sideskirt"},
	{"Upswept Exhaust"},
	{"Twin Exhaust"},
	{"Large Exhaust"},
	{"Medium Exhaust"},
	{"Small Exhaust"},
	{"Fury Spoiler"},
	{"Square Fog Lamps"},
	{"Offroad Wheels"},
	{"Right Alien Sideskirt 'Sultan'"},
	{"Left Alien Sideskirt 'Sultan'"},
	{"Alien Exhaust 'Sultan'"},
	{"X-Flow Exhaust 'Sultan'"},
	{"Left X-Flow Sideskirt 'Sultan'"},
	{"Right X-Flow Sideskirt 'Sultan'"},
	{"Alien Roof Vent 'Sultan'"},
	{"X-Flow Roof Vent 'Sultan'"},
	{"Alien Exhaust 'Elegy'"},
	{"X-Flow Roof Vent 'Elegy'"},
	{"Right Alien Sideskirt 'Elegy'"},
	{"X-Flow Exhaust 'Elegy'"},
	{"Alien Roof Vent 'Elegy'"},
	{"Right X-Flow Sideskirt 'Elegy'"},
	{"Left Alien Sideskirt 'Elegy'"},
	{"Right X-Flow Sideskirt 'Elegy'"},
	{"Right Chrome Sideskirt 'Broadway'"},
	{"Slamin Exhaust 'Broadway'"},
	{"Chrome Exhaust 'Broadway'"},
	{"X-Flow Exhaust 'Flash'"},
	{"Alien Exhaust 'Flash'"},
	{"Right Alien Sideskirt 'Flash'"},
	{"Right X-Flow Sideskirt 'Flash'"},
	{"Alien Spoiler 'Flash'"},
	{"X-Flow Spoiler 'Flash'"},
	{"Left Alien Sideskirt 'Flash'"},
	{"Left X-Flow Sideskirt 'Flash'"},
	{"X-Flow Roof 'Flash'"},
	{"Alien Roof 'Flash'"},
	{"Alien Roof 'Stratum'"},
	{"Right Alien Sideskirt 'Stratum'"},
	{"Right X-Flow Sideskirt 'Stratum'"},
	{"Alien Spoiler 'Stratum'"},
	{"X-Flow Exhaust 'Stratum'"},
	{"X-Flow Spoiler 'Stratum'"},
	{"X-Flow Roof 'Stratum'"},
	{"Left Alien Sideskirt 'Stratum'"},
	{"Left X-Flow Sideskirt 'Stratum'"},
	{"Alien Exhaust 'Stratum'"},
	{"Alien Exhaust 'Jester'"},
	{"X-Flow Exhaust 'Jester'"},
	{"Alien Roof 'Jester'"},
	{"X-Flow Roof 'Jester'"},
	{"Right Alien Sideskirt 'Jester'"},
	{"Right X-Flow Sideskirt 'Jester'"},
	{"Left Alien Sideskirt 'Jester'"},
	{"Left X-Flow Sideskirt 'Jester'"},
	{"Shadow Wheels"},
	{"Mega Wheels"},
	{"Rimshine Wheels"},
	{"Wires Wheels"},
	{"Classic Wheels"},
	{"Twist Wheels"},
	{"Cutter Wheels"},
	{"Switch Wheels"},
	{"Grove Wheels"},
	{"Import Wheels"},
	{"Dollar Wheels"},
	{"Trance Wheels"},
	{"Atomic Wheels"},
	{"Stereo Sound"},
	{"Hydraulics"},
	{"Alien Roof 'Uranus'"},
	{"X-Flow Exhaust 'Uranus'"},
	{"Right Alien Sideskirt 'Uranus'"},
	{"X-Flow Roof 'Uranus'"},
	{"Alien Exhaust 'Uranus'"},
	{"Right X-Flow Sideskirt 'Uranus'"},
	{"Left Alien Sideskirt 'Uranus'"},
	{"Right X-Flow Sideskirt 'Uranus'"},
	{"Ahab Wheels"},
	{"Virtual Wheels"},
	{"Access Wheels"},
	{"Left Chrome Sideskirt 'Broadway'"},
	{"Chrome Grill Bullbar 'Remington'"},
	{"Left 'Chrome Flames' Sideskirt 'Remington'"},
	{"Left 'Chrome Strip' Sideskirt 'Savanna'"},
	{"Corvetible Roof 'Blade'"},
	{"Chrome Exhaust 'Blade'"},
	{"Slamin Exhaust 'Blade'"},
	{"Right 'Chrome Arches' Sideskirt 'Remington'"},
	{"Left 'Chrome Strip' Sideskirt 'Blade'"},
	{"Right 'Chrome Strip' Sideskirt 'Blade'"},
	{"Chrome Rear Bullbars 'Slamvan'"},
	{"Slamin Rear Bullbars 'Slamvan'"},
	{"Little Front Sign? 'Slamvan'"},
	{"Little Front Sign? 'Slamvan'"},
	{"Chrome Exhaust 'Slamvan'"},
	{"Slamin Exhaust 'Slamvan'"},
	{"Chrome Front Bullbars 'Slamvan'"},
	{"Slamin Front Bullbars 'Slamvan'"},
	{"Chrome Front Bumper 'Slamvan'"},
	{"Right 'Chrome Trim' Sideskirt 'Slamvan'"},
	{"Right 'Wheelcovers' Sideskirt 'Slamvan'"},
	{"Left 'Chrome Trim' Sideskirt 'Slamvan'"},
	{"Left 'Wheelcovers' Sideskirt 'Slamvan'"},
	{"Right 'Chrome Flames' Sideskirt 'Remington'"},
	{"Bullbar Chrome Bars 'Remington'"},
	{"Left 'Chrome Arches' Sideskirt 'Remington'"},
	{"Bullbar Chrome Lights 'Remongton'"},
	{"Chrome Exhaust 'Remington'"},
	{"Slamin Exhaust 'Remington'"},
	{"Vinyl Hardtop 'Blade'"},
	{"Chrome Exhaust 'Savanna'"},
	{"Hardtop Roof 'Savanna'"},
	{"Softtop Roof 'Savanna'"},
	{"Slamin Exhaust 'Savanna'"},
	{"Right 'Chrome Strip' Sideskirt 'Savanna'"},
	{"Right 'Chrome Strip' Sideskirt 'Tornado'"},
	{"Slamin Exhaust 'Tornado'"},
	{"Chrome Exhaust 'Tornado'"},
	{"Left 'Chrome Strip' Sideskirt 'Tornado'"},
	{"Alien Spoiler 'Sultan'"},
	{"X-Flow Spoiler 'Sultan'"},
	{"X-Flow Rear Bumper 'Sultan'"},
	{"Alien Rear Bumper 'Sultan'"},
	{"Left Oval Vents"},
	{"Right Oval Vents"},
	{"Left Square Vents"},
	{"Right Square Vents"},
	{"X-Flow Spoiler 'Elegy'"},
	{"Alien Spoiler 'Elegy'"},
	{"X-Flow Rear Bumper 'Elegy'"},
	{"Alien Rear Bumper 'Elegy'"},
	{"Alien Rear Bumper 'Flash'"},
	{"X-Flow Rear Bumper 'Flash'"},
	{"X-Flow Front Bumper 'Flash'"},
	{"Alien Front Bumper 'Flash'"},
	{"Alien Rear Bumper 'Stratum'"},
	{"Alien Front Bumper 'Stratum'"},
	{"X-Flow Rear Bumper 'Stratum'"},
	{"X-Flow Front Bumper 'Stratum'"},
	{"X-Flow Spoiler 'Jester'"},
	{"Alien Rear Bumper 'Jester'"},
	{"Alien Front Bumper 'Jester'"},
	{"X-Flow Rear Bumper 'Jester'"},
	{"Alien Spoiler 'Jester'"},
	{"X-Flow Spoiler 'Uranus'"},
	{"Alien Spoiler 'Uranus'"},
	{"X-Flow Front Bumper 'Uranus'"},
	{"Alien Front Bumper 'Uranus'"},
	{"X-Flow Rear Bumper 'Uranus'"},
	{"Alien Rear Bumper 'Uranus'"},
	{"Alien Front Bumper 'Sultan'"},
	{"X-Flow Front Bumper 'Sultan'"},
	{"Alien Front Bumper 'Elegy'"},
	{"X-Flow Front Bumper 'Elegy'"},
	{"X-Flow Front Bumper 'Jester'"},
	{"Chrome Front Bumper 'Broadway'"},
	{"Slamin Front Bumper 'Broadway'"},
	{"Chrome Rear Bumper 'Broadway'"},
	{"Slamin Rear Bumper 'Broadway'"},
	{"Slamin Rear Bumper 'Remington'"},
	{"Chrome Front Bumper 'Remington'"},
	{"Chrome Rear Bumper 'Remington'"},
	{"Slamin Front Bumper 'Blade'"},
	{"Chrome Front Bumper 'Blade'"},
	{"Slamin Rear Bumper 'Blade'"},
	{"Chrome Rear Bumper 'Blade'"},
	{"Slamin Front Bumper 'Remington'"},
	{"Slamin Rear Bumper 'Savanna'"},
	{"Chrome Rear Bumper 'Savanna'"},
	{"Slamin Front Bumper 'Savanna'"},
	{"Chrome Front Bumper 'Savanna'"},
	{"Slamin Front Bumper 'Tornado'"},
	{"Chrome Front Bumper 'Tornado'"},
	{"Chrome Rear Bumper 'Tornado'"},
	{"Slamin Rear Bumper 'Tornado'"}
};

stock GetComponentName(component) {

	new componentname[75];
	
	if (component < 0 || component >= sizeof (ModName) + 1000) {
	    strcat(componentname, "Nenhum");
	    return componentname;
	}
	strcat(componentname, ModName[component-1000]);
	return componentname;
}
