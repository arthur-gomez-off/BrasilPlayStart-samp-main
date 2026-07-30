/*Include feita para o servidor Brasil Perfect City
Criada por dimmy_scarface para uso exclusivo

Porcentagem de precisão:  80%
Data:                     04/08/2015
Hora:                     16:31
Versão:                   2.0.1       */

#define isValidState(%0,%1)  (%0==INVALID_OBJECT_ID&&%1==INVALID_VEHICLE_ID)

enum aimbotEnum {
	 Float:aimFirePos[6],
	 aimSpectate,
	 aimLastSpectate,
	 Float: LastShot[6],
	 TickShot,
	 Bullets,
}

new aimInfo[MAX_PLAYERS][aimbotEnum];

public OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
	if (hittype == BULLET_HIT_TYPE_PLAYER && !IsPlayerInAnyVehicle(playerid) && !IsPlayerInAnyVehicle(hitid)) {
	    
	    new
		hitSurfingObject   = GetPlayerSurfingObjectID(hitid),
		hitSurfingVehicle  = GetPlayerSurfingVehicleID(hitid),
		Float:hitDistance
		;
	    
	    //Anti Pro-Aimbot
	    GetPlayerLastShotVectors(playerid,
		aimInfo[playerid][aimFirePos][0],aimInfo[playerid][aimFirePos][1],aimInfo[playerid][aimFirePos][2],
		aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5]);

        hitDistance = GetPlayerDistanceFromPoint(hitid, aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5]);

		hitmarkForAdmins(playerid, aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5]);

		if (isValidState(hitSurfingObject,hitSurfingVehicle) && hitDistance > 6.0 && hitDistance < 200.0
		&& IsPlayerInRangeOfPoint(playerid, 6.0, aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5])) {
		
		    PlayerCheater(playerid, 20, "Pro-Aimbot");
		   	SetPVarInt(playerid, "WarnningAimbot", GetPVarInt(playerid, "WarnningAimbot") + 1);
		}
		// Anti Cam hack
		GetPlayerCameraPos(playerid, aimInfo[playerid][aimFirePos][0],aimInfo[playerid][aimFirePos][1],aimInfo[playerid][aimFirePos][2]);
		hitDistance = GetPlayerDistanceFromPoint(playerid, aimInfo[playerid][aimFirePos][0],aimInfo[playerid][aimFirePos][1],aimInfo[playerid][aimFirePos][2]);

		if(hitDistance > 10.0) {
		
		    PlayerCheater(playerid, 21, "Cam-Hack");
		}
		
		// Anti Skin-Aimbot
	    if (GetTickCount() < aimInfo[playerid][TickShot]) {

			if (!IsPlayerInRangeOfPoint(hitid, 0.9, aimInfo[playerid][LastShot][0],aimInfo[playerid][LastShot][1],aimInfo[playerid][LastShot][2]) && GetPlayerSpeedAimbot(hitid) > 4) {
			    aimInfo[playerid][Bullets] ++;

				if ( weaponid == 24 || weaponid == 25 || weaponid == 34 ) {

					if (aimInfo[playerid][Bullets] > 4) {

						OnPlayerAimbot(playerid);
			        }
			    }
			}
			
			GetPlayerPos(hitid, aimInfo[playerid][LastShot][0],aimInfo[playerid][LastShot][1],aimInfo[playerid][LastShot][2]);
	    } else {
	    	aimInfo[playerid][TickShot] = GetTickCount() + 5000;
	    	aimInfo[playerid][Bullets] = 0;
		}
	} else {
	   	aimInfo[playerid][TickShot] = GetTickCount() + 5000;
	   	aimInfo[playerid][Bullets] = 0;
	}
	#if defined aimOnPlayerWeaponShot
    	return aimOnPlayerWeaponShot(playerid, weaponid, hittype, hitid, fX, fY, fZ);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnPlayerWeaponShot
	#undef OnPlayerWeaponShot
#else
	#define _ALS_OnPlayerWeaponShot
#endif
#define OnPlayerWeaponShot aimOnPlayerWeaponShot
#if defined aimOnPlayerWeaponShot
	forward aimOnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ);
#endif

stock GetPlayerSpeedAimbot(playerid)
{
    new Float:ST[4];
    GetPlayerVelocity(playerid,ST[0],ST[1],ST[2]);
    ST[3] = floatsqroot(floatpower(floatabs(ST[0]), 2.0) + floatpower(floatabs(ST[1]), 2.0) + floatpower(floatabs(ST[2]), 2.0)) * 179.28625;
    return floatround(ST[3]);
}

static stock OnPlayerAimbot(playerid) {
	aimInfo[playerid][TickShot] = GetTickCount() + 5000;
	aimInfo[playerid][Bullets] = 0;
	PlayerCheater(playerid, 23, "Skin-Aimbot");
}

stock hitmarkForAdmins(playerid, Float:hitX, Float:hitY, Float:hitZ) {

	new playerobjectid, admin = aimInfo[playerid][aimLastSpectate];
	
	if (admin != INVALID_PLAYER_ID && aimInfo[admin][aimSpectate] == playerid)
	{
 		playerobjectid = CreatePlayerObject(admin, 2114, hitX, hitY, hitZ, 0.0, 0.0, 0.0);

		PlayerPlaySound(admin, 17802, 0.0, 0.0, 0.0);
		SetTimerEx("destroyHitMark", 1000, false, "ii", admin, playerobjectid);
	}
}

forward destroyHitMark(playerid, playerobjectid);
public destroyHitMark(playerid, playerobjectid) {

	DestroyPlayerObject(playerid, playerobjectid);
}

stock aimPlayerSpectatePlayer(playerid, targetplayerid, mode = SPECTATE_MODE_NORMAL) {

    aimInfo[playerid][aimSpectate] = targetplayerid;
    
    if (IsPlayerConnected(targetplayerid))
    	aimInfo[targetplayerid][aimLastSpectate] = playerid;

	return PlayerSpectatePlayer(playerid, targetplayerid, mode);
}

public OnPlayerConnect(playerid) {

	aimInfo[playerid][aimSpectate] = INVALID_PLAYER_ID;
	aimInfo[playerid][aimLastSpectate] = INVALID_PLAYER_ID;

	#if defined aimOnPlayerConnect
		return aimOnPlayerConnect(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerConnect
	#undef OnPlayerConnect
#else
	#define _ALS_OnPlayerConnect
#endif
#define OnPlayerConnect aimOnPlayerConnect
#if defined aimOnPlayerConnect
	forward aimOnPlayerConnect(playerid);
#endif

public OnPlayerSpawn(playerid) {

	aimInfo[playerid][aimSpectate] = INVALID_PLAYER_ID;

	#if defined aimOnPlayerSpawn
		return aimOnPlayerSpawn(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerSpawn
	#undef OnPlayerSpawn
#else
	#define _ALS_OnPlayerSpawn
#endif
#define OnPlayerSpawn aimOnPlayerSpawn
#if defined aimOnPlayerSpawn
	forward aimOnPlayerSpawn(playerid);
#endif

#define PlayerSpectatePlayer aimPlayerSpectatePlayer



