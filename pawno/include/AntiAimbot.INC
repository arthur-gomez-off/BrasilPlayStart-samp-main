/*Include feita para o servidor Brasil Perfect City
Criada por dimmy_scarface para uso exclusivo

Porcentagem de precisão:  80%
Data:                     04/08/2015
Hora:                     16:31
Versão:                   2.0.1       */

enum aimbotEnum {
	 Float:aimFirePos[6],
	 aimSpectate,
	 Float: LastShot[6],
}

enum ctinfo
{
	Float:Colete,
	Float:cVida,
};
new ds_info[MAX_PLAYERS][ctinfo];

new aimInfo[MAX_PLAYERS][aimbotEnum];

public OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
	if (hittype == BULLET_HIT_TYPE_PLAYER)
	{
      	if( !( -1000.0 <= fX <= 1000.0 ) || !( -1000.0 <= fY <= 1000.0 ) || !( -1000.0 <= fZ <= 1000.0 ) ) {
			return 0;
        }
	}

	if (weaponid < 22 || weaponid > 38) {
	    return 0;
	}

	if (hittype == BULLET_HIT_TYPE_PLAYER) {
	    
	    //Anti Pro-Aimbot
	    GetPlayerLastShotVectors(playerid,
		aimInfo[playerid][aimFirePos][0],aimInfo[playerid][aimFirePos][1],aimInfo[playerid][aimFirePos][2],
		aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5]);

		hitmarkForAdmins(playerid, aimInfo[playerid][aimFirePos][3],aimInfo[playerid][aimFirePos][4],aimInfo[playerid][aimFirePos][5]);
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

static hitmarkForAdmins(playerid, Float:hitX, Float:hitY, Float:hitZ) {

	foreach(new admin : Player) {
	
	    if(aimInfo[admin][aimSpectate] == playerid) {
	    
	        new
	            playerobjectid = CreatePlayerObject(admin, 2114, hitX, hitY, hitZ, 0.0, 0.0, 0.0);
	            
			PlayerPlaySound(admin, 17802, 0.0, 0.0, 0.0);
			SetTimerEx("destroyHitMark", 3000, false, "ii", admin, playerobjectid);
	    }
	}
}

forward destroyHitMark(playerid, playerobjectid);
public destroyHitMark(playerid, playerobjectid) {

	DestroyPlayerObject(playerid, playerobjectid);
}

stock aimPlayerSpectatePlayer(playerid, targetplayerid, mode = SPECTATE_MODE_NORMAL) {

    aimInfo[playerid][aimSpectate] = targetplayerid;

	return PlayerSpectatePlayer(playerid, targetplayerid, mode);
}

public OnPlayerConnect(playerid) {

	aimInfo[playerid][aimSpectate] = INVALID_PLAYER_ID;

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

    ds_info[playerid][cVida] = 100.0;
    ds_info[playerid][Colete] = 0.0;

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

public OnPlayerConnect(playerid)
{
    ds_info[playerid][cVida] = 100.0;
    ds_info[playerid][Colete] = 0.0;
	#if defined ab_OnPlayerConnect
	    return ab_OnPlayerConnect(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerConnect
    #undef OnPlayerConnect
#else
    #define _ALS_OnPlayerConnect
#endif
#define OnPlayerConnect ab_OnPlayerConnect
#if defined ab_OnPlayerConnect
	forward ab_OnPlayerConnect(playerid);
#endif






#define PlayerSpectatePlayer aimPlayerSpectatePlayer


//-------- COLETE/VIDA ---------
stock ab_SetPlayerArmour(playerid, Float:armour)
{
	ds_info[playerid][Colete] = armour;
	SetPlayerArmour(playerid, armour);
	return 1;
}
stock ab_SetPlayerHealth(playerid, Float:health)
{
	ds_info[playerid][cVida] = health;
	SetPlayerHealth(playerid, health);
	return 1;
}



	stock GetPlayerArmourBCS(playerid, &Float:colete){
		colete = ds_info[playerid][Colete];
	}
	stock GetPlayerHealthBCS(playerid, &Float:vida){
		vida = ds_info[playerid][cVida];
		return 1;
	}

	#define GetPlayerHealth GetPlayerHealthBCS
	#define GetPlayerArmour GetPlayerArmourBCS

	public OnPlayerTakeDamage(playerid, issuerid, Float:amount, weaponid, bodypart)
	{
		if(issuerid == INVALID_PLAYER_ID){
	 		ds_info[playerid][cVida] -= amount;
		}
		#if defined ab_OnPlayerTakeDamage
		    return ab_OnPlayerTakeDamage(playerid, issuerid, amount, weaponid, bodypart);
		#else
		    return 1;
		#endif
	}

	#if defined _ALS_OnPlayerTakeDamage
		#undef OnPlayerTakeDamage
	#else
		#define _ALS_OnPlayerTakeDamage
	#endif
	#define OnPlayerTakeDamage ab_OnPlayerTakeDamage
	#if defined ab_OnPlayerTakeDamage
	    forward ab_OnPlayerTakeDamage(playerid, issuerid, Float:amount, weaponid, bodypart);
	#endif








#if defined _ALS_SetPlayerArmour
	#undef SetPlayerArmour
#else
	#define _ALS_SetPlayerArmour
#endif
#define SetPlayerArmour                 ab_SetPlayerArmour

#if defined _ALS_SetPlayerHealth
	#undef SetPlayerHealth
#else
	#define _ALS_SetPlayerHealth
#endif
#define SetPlayerHealth                 ab_SetPlayerHealth


