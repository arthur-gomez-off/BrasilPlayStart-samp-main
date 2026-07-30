/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                        Módulo: Missil - em construção
						 ==========================

\**--------------------------------------------------------------------------**/

// Defines
#define MAX_SAM    		    (50)
#define MAX_MISSIL_PER_SAM  (15)

// Valid
#define IsValidSam(%0) Iter_Contains(iterSam, %0)

// Enums
enum SAM_enum {

Text3D:
	SamText,
	SamObject,
	SamTargetVehicle,
}
new SamInfo[MAX_SAM][SAM_enum];

enum SAM_Missil_enum {

	MissilObject,
	MissilVehicle,
	MissilTimeDestroy,
}
new MissileSAM[MAX_SAM][MAX_MISSIL_PER_SAM][SAM_Missil_enum];

// Iterators
new Iterator:iterSam<MAX_SAM>;
new Iterator:iterSamMissile[MAX_SAM]<MAX_MISSIL_PER_SAM>;

// Timer
static TimerSam = -1;

// Stocks

stock createSam(Float:x, Float:y, Float:z) {

	new index = Iter_Free(iterSam);
	
	if (index != -1) {
	
	    // Add
	    Iter_Add(iterSam, index);
	    
	    // Set
		SamInfo[index][SamObject] = CreateDynamicObject(3267, x, y, z, 0.0, 0.0, 0.0);
		SamInfo[index][SamText]   = CreateDynamic3DTextLabel("SAMSITE\nMisseis: 15\nVida: 1000.0", 0xFFFFFFDD, x, y, z, 25.0);

		Iter_Init(iterSamMissile[index]);
		
		// Timer
		if (TimerSam == -1) {
		    TimerSam = SetTimer("updateSams", SAM_UPDATE_INTERVAL, true);
		}
	}
	return index;
}

stock destroySam(samid) {

	if (IsValidSam(samid)) {
	
	    // Destroy
		Iter_Remove(iterSam, samid);
		
		// Destroy object
		DestroyDynamicObject(SamInfo[index][SamObject]);
		DestroyDynamic3DTextLabel(SamInfo[index][SamText]);
	
	    return 1;
	}
	return 0;
}

stock countSams() return Iter_Count(iterSam);

stock setSamPos(samid, Float:x, Float:y, Float:z) {

	if (IsValidSam(samid)) {

	    return 1;
	}
	return 0;
}

stock launchSamMissil(samid, vehicleid) {

	if (IsValidSam(samid)) {

	    return 1;
	}
	return 0;
}

stock countSamMissil(samid) {

	if (IsValidSam(samid)) {

	    return Iter_Count(iterSamMissile[samid]);
	}
	return 0;
}












