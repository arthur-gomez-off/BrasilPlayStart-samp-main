
/*
native DS_CreateFire(Float:x, Float:y, Float:z, Float:health);
native DS_DestroyFire(fireid);
native DS_DestroyAllFire();
native IsValidFire(fireid);
native IsPlayerInFire(playerid, fireid);
native IsPlayerInAnyFire(playerid);
native GetPlayerFire(playerid);
*/
//Callbacks
forward OnFireDamagePlayer(fireid, damagedid);
forward OnPlayerKillFire(playerid, fireid);
forward f_OnPlayerUpdate(playerid);
forward UpdateFire();
forward f_init();





#define Holding(%0) \
	((newkeys & (%0)) == (%0))
#define MAX_FIRES 			10
#define INVALID_FIRE        0xFFFF



public f_init()
{
	SetTimer("UpdateFire", 500, 1);
}	


enum f_info
{
	fireo,
 	Float:firex,
 	Float:firey,
 	Float:firez,
 	Float:fireh,
 	Text3D:firet,
 	bool:firec,
};
new fireinfo[MAX_FIRES][f_info];

stock AddFire(Float:x, Float:y, Float:z)
{
	for(new i; i < MAX_FIRES; i++)
	{
	    if(!fireinfo[i][firec])
	    {
	        fireinfo[i][firet] = Create3DTextLabel("100/100", 0xFF0000FF, x, y, z, 10.0, 0);
	        
			fireinfo[i][fireo] = CreateObject(18690, x, y, z-2.0, 0, 0, 0.0);
			fireinfo[i][firex] = x;
			fireinfo[i][firey] = y;
			fireinfo[i][firez] = z;
			fireinfo[i][fireh] = 100.0;
			fireinfo[i][firec] = true;
			return i;
		}
	}
	return INVALID_FIRE;
}
stock DeleteFire(fireid)
{
	if(IsValidFire(fireid))
	{
		DestroyObject(fireinfo[fireid][fireo]);
		Delete3DTextLabel(fireinfo[fireid][firet]);
		fireinfo[fireid][firec] = false;
	}
}
stock DeleteAllFire()
{
	for(new i; i < MAX_FIRES; i++)
	{
		DeleteFire(i);
	}
}
stock IsValidFire(fireid)
{
	if(fireinfo[fireid][firec])
	    return 1;
	return 0;
}

stock GetPlayerFire(playerid)
{
	for(new i; i < MAX_FIRES; i++)
	{
	    if(IsValidFire(i) && IsPlayerInRangeOfPoint(playerid, 1.5, fireinfo[i][firex],  fireinfo[i][firey],  fireinfo[i][firez]))
	    {
	        return i;
		}
	}
	return 0;
}
stock IsPlayerInFire(playerid, fireid)
{
	if(GetPlayerFire(playerid) == fireid)
	    return true;
	return false;
}
stock IsPlayerInAnyFire(playerid)
{
	return GetPlayerFire(playerid);
}


public f_OnPlayerUpdate(playerid)
{
	new newkeys,l,u;
	GetPlayerKeys(playerid, newkeys, l, u);
	if(Holding(KEY_FIRE))
	{
        if(GetPlayerWeapon(playerid) == 42)
        {
            for(new i; i < MAX_FIRES; i++)
 	    	{
 	        	if(IsValidFire(i))
 	        	{
 	        	    if(PlayerFaces(playerid, fireinfo[i][firex],  fireinfo[i][firey],  fireinfo[i][firez], 1.0) &&
 					IsPlayerInRangeOfPoint(playerid, 5, fireinfo[i][firex],  fireinfo[i][firey],  fireinfo[i][firez]))
 	        		{
 	        		    fireinfo[i][fireh] -= 10.0;
 	        		    new stringf[45];
 	        		    format(stringf, 44, "%.0f/100", fireinfo[i][fireh]);
			    		Update3DTextLabelText(fireinfo[i][firet], 0xFF0000FF, stringf);
					    if(fireinfo[i][fireh] < 0.1)
					    {
							DeleteFire(i);
							CallRemoteFunction("OnPlayerKillFire", "dd", playerid, i);
						}
					}
				}
			}
		}
	}
	return 1;
}


Float:DistanceCameraTargetToLocation(Float:CamX, Float:CamY, Float:CamZ,   Float:ObjX, Float:ObjY, Float:ObjZ,   Float:FrX, Float:FrY, Float:FrZ) {

	new Float:TGTDistance;
	TGTDistance = floatsqroot((CamX - ObjX) * (CamX - ObjX) + (CamY - ObjY) * (CamY - ObjY) + (CamZ - ObjZ) * (CamZ - ObjZ));
	new Float:tmpX, Float:tmpY, Float:tmpZ;
	tmpX = FrX * TGTDistance + CamX;
	tmpY = FrY * TGTDistance + CamY;
	tmpZ = FrZ * TGTDistance + CamZ;
	return floatsqroot((tmpX - ObjX) * (tmpX - ObjX) + (tmpY - ObjY) * (tmpY - ObjY) + (tmpZ - ObjZ) * (tmpZ - ObjZ));
}

stock PlayerFaces(playerid, Float:x, Float:y, Float:z, Float:radius)
{
        new Float:cx,Float:cy,Float:cz,Float:fx,Float:fy,Float:fz;
        GetPlayerCameraPos(playerid, cx, cy, cz);
        GetPlayerCameraFrontVector(playerid, fx, fy, fz);
        return (radius >= DistanceCameraTargetToLocation(cx, cy, cz, x, y, z, fx, fy, fz));
}

public UpdateFire()
{
    foreach(Player, i)f_OnPlayerUpdate(i);
	for(new i = 0; i<MAX_FIRES; i++)
	{
		if(IsValidFire(i))
		{
			foreach(Player, p)
			{
				if(IsPlayerInRangeOfPoint(p, 1.5, fireinfo[i][firex], fireinfo[i][firey], fireinfo[i][firez]) && !IsPlayerInAnyVehicle(p))
				{
	  				new Float:HP;
		    		GetPlayerHealth(p, HP);
	  				SetPlayerHealth(p, HP-5);
	  				CallRemoteFunction("OnFireDamagePlayer", "dd", i, p);
				}	
			}
		}
	}
	return 0;
}
