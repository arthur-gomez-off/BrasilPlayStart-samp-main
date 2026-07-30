/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Parque
						 ==========================

\**--------------------------------------------------------------------------**/

static objectCadeiras[4];
static bool:cadeirasUpdown;

stock createObjectsPark() {
	CreateDynamicObject(19278, 1457.60815, -1620.99817, 60.63794,   0.00000, 0.00000, 0.00000);
	objectCadeiras[0] = CreateDynamicObject(2748, 1458.77527, -1620.95178, 14.28760,   0.00000, 0.00000, 90.00000);
	objectCadeiras[1] = CreateDynamicObject(2748, 1456.47375, -1620.94080, 14.29060,   0.00000, 0.00000, 270.00000);
	objectCadeiras[2] = CreateDynamicObject(2748, 1457.61658, -1622.00952, 14.27560,   0.00000, 0.00000, 360.00000);
	objectCadeiras[3] = CreateDynamicObject(2748, 1457.71423, -1619.90735, 14.29460,   0.00000, 0.00000, 180.00000);

    updateMovementCadeiras();
}

serverCallback: updateMovementCadeiras() {

    static
     	Float:x, Float:y, Float:z;

	if (!cadeirasUpdown) {

		for(new index; index < sizeof objectCadeiras; index++) {
		    GetDynamicObjectPos(objectCadeiras[index], x, y, z);
		    MoveDynamicObject(objectCadeiras[index], x, y, 105.0000, 4.0);
		}

	    cadeirasUpdown = true;
	} else {

		for(new index; index < sizeof objectCadeiras; index++) {
		    GetDynamicObjectPos(objectCadeiras[index], x, y, z);
		    MoveDynamicObject(objectCadeiras[index], x, y, 14.2756, 4.0);
		}
        cadeirasUpdown = false;
	}
}

stock checkOnDynamicObjectMoved(objectid) {

	if (objectCadeiras[0] == objectid) {

	    SetTimer("updateMovementCadeiras", 10000, false);
	}
}

/*
2485 Carrinho
2484 Barquinho
2469 Aviaozinho
2499 Pipa
1276 Bicho de pelucia
11704 Mascara*/
