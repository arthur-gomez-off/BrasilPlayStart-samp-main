/** -------------------------------------------------------------------------- **\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Medkit
						 ==========================

\** -------------------------------------------------------------------------- **/

#define 		MAX_MEDKIT   		100

enum MedkitEnum
{
	medkitObject[2],
	medkitWorld,
	medkitTime,
	Float:medkitPos[3],
	Float:medkitLife,
};
new MedkitInfo[MAX_MEDKIT][MedkitEnum];

new Iterator:IterMedkit<MAX_MEDKIT>;

stock createMedKit(playerid, Float:medLife = 150.0)
{
	new Float:x,
		Float:y,
		Float:z;

	GetPlayerPos(playerid, x, y, z);
	
	new id = Iter_Free(IterMedkit);
	
	if (id != -1)
	{
	    Iter_Add(IterMedkit, id);
	    
	    x += randomfloat(0.3);
		y += randomfloat(0.3);
		z -= 1.0;
	        
		SoundInRange(20800, 10.0, x, y, z);
	        
		MedkitInfo[id][medkitPos][0] = x;
	 	MedkitInfo[id][medkitPos][1] = y;
		MedkitInfo[id][medkitPos][2] = z;
	        
		MedkitInfo[id][medkitLife] = medLife;
	        
		MedkitInfo[id][medkitWorld] = GetPlayerVirtualWorld(playerid);
	        
		MedkitInfo[id][medkitObject][0] = CreateDynamicObject(11736, x, y, z, 0.0, 0.0, 0.0, MedkitInfo[id][medkitWorld]);
		MedkitInfo[id][medkitObject][1] = CreateDynamicObject(19606, x, y, z - 1.3, 0.0, 0.0, 0.0, MedkitInfo[id][medkitWorld]);
	        
		MedkitInfo[id][medkitTime] = gettime() + 10 * 60;
	}
	return id;
}

stock destroyMedKit(id)
{
    if (Iter_Contains(IterMedkit, id))
    {
		Iter_Remove(IterMedkit, id);

		SoundInRange(17807, 10.0, MedkitInfo[id][medkitPos][0], MedkitInfo[id][medkitPos][1], MedkitInfo[id][medkitPos][2]);

		DestroyDynamicObject(MedkitInfo[id][medkitObject][0]);
		DestroyDynamicObject(MedkitInfo[id][medkitObject][1]);
	}
	return true;
}

stock givePlayerLife(playerid, Float:life)
{
	if (gettime() < GetPVarInt(playerid, "timerKill")) return false;

	new Float:playerLife[2];
	
	GetPlayerHealth(playerid, playerLife[0]);
	GetPlayerArmour(playerid, playerLife[1]);
	
	if (playerLife [0] > 100.0) playerLife [0] = 100.0;
	
	SetPlayerHealth(playerid, playerLife[0] + life);
	
	life -= floatsub(100.0, playerLife[0]);
	
 	if (life < 0.0) life = 0.0;

	SetPlayerArmour(playerid, playerLife[1] + life);
	
	return 1;
}

serverCallback: Float:getPlayerLife(playerid)
{
	new Float:playerLife[2];

	GetPlayerHealth(playerid, playerLife [0]);
	GetPlayerArmour(playerid, playerLife [1]);

	return playerLife [0] + playerLife [1];
}

public OnPlayerShootDynamicObject(playerid, weaponid, objectid, Float:x, Float:y, Float:z)
{
	for (new medkit; medkit != MAX_MEDKIT; medkit++)
	{
		if (MedkitInfo[medkit][medkitObject][0] == objectid) destroyMedKit(medkit);
	}

	#if defined medOnPlayerShootDynamicObject
	    return medOnPlayerShootDynamicObject(playerid, weaponid, objectid, x, y, z);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerShootDynamicObject
	#undef OnPlayerShootDynamicObject
#else
	#define _ALS_OnPlayerShootDynamicObject
#endif
#define OnPlayerShootDynamicObject medOnPlayerShootDynamicObject
#if defined medOnPlayerShootDynamicObject
	forward medOnPlayerShootDynamicObject(playerid, weaponid, objectid, Float:x, Float:y, Float:z);
#endif









