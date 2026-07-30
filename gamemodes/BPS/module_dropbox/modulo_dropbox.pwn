/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Project City
                              ® 2012 - 2016
                             Módulo: Drop de caixas
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_DROP_BOX    (20)

enum dropBoxEnum {

	boxPickup,
	boxType,
	boxIgnore,
	Text3D:boxLabel,
}
new DropBoxInfo[MAX_DROP_BOX][dropBoxEnum];
new Iterator:IterBox<MAX_DROP_BOX>;

stock createDropBox(playerid) {

	new rdon = random(20);

	if (rdon == 10) {

		new id = Iter_Free(IterBox);

		if ( id != -1 ) {

		    new Float:pX, Float:pY, Float:pZ;
		    GetPlayerPos(playerid, pX, pY, pZ);

		    Iter_Add(IterBox, id);

		    new boxrandom = random(3) + 1;

		    if (boxrandom == 3) {
                boxrandom = random(3) + 1;
		    }

	     	return DropBoxType(boxrandom, pX, pY, pZ, playerid);
		}
	}

	return 0;
}

stock DropBoxType(type, Float:pX, Float:pY, Float:pZ, ignoreid = INVALID_PLAYER_ID) {

	new id = Iter_Free(IterBox);

	if ( id != -1 ) {

		Iter_Add(IterBox, id);

		new string_box[144];

		pX += randomfloat(3.0) - randomfloat(3.0);
		pY += randomfloat(3.0) - randomfloat(3.0);

        DropBoxInfo[id][boxIgnore] = ignoreid;

        SoundToAll(41601);

		switch(type) {

		    case 1: {

		        format(string_box, sizeof (string_box), "[{FFFFFF}Caixa Surpresa{00AAFF}] Uma caixa surpresa {FFFFFF}PEQUENA{00AAFF} foi derrubada em: %s",  GetPoint2DZone(pX, pY, pZ));
		        SendClientMessageToAll(0x00AAFFFF, string_box);

		        DropBoxInfo[id][boxLabel]  = CreateDynamic3DTextLabel("•\nCaixa Surpresa {FFFFFF}Pequena", 0x00AAFFF5, pX, pY, pZ + 0.5, 15.0);
		        DropBoxInfo[id][boxType]   = ITEM_TYPE_CAIXAPEQUENA;
                DropBoxInfo[id][boxPickup] = CreateDynamicPickup(19054, 24, pX, pY, pZ);
		    }
		    case 2: {

		        format(string_box, sizeof (string_box), "[{FFFFFF}Caixa Surpresa{00AAFF}] Uma caixa surpresa {FFFFFF}MÉDIA{00AAFF} foi derrubada em: %s",  GetPoint2DZone(pX, pY, pZ));
		        SendClientMessageToAll(0x00AAFFFF, string_box);

		        DropBoxInfo[id][boxLabel]  = CreateDynamic3DTextLabel("•\nCaixa Surpresa {FFFFFF}Média", 0x00AAFFF5, pX, pY, pZ + 0.5, 15.0);
		        DropBoxInfo[id][boxType]   = ITEM_TYPE_CAIXAMEDIA;
		        DropBoxInfo[id][boxPickup] = CreateDynamicPickup(19055, 24, pX, pY, pZ);
		    }
		    case 3: {

 		        format(string_box, sizeof (string_box), "[{FFFFFF}Caixa Surpresa{00AAFF}] Uma caixa surpresa {FFFFFF}GRANDE{00AAFF} foi derrubada em: %s",  GetPoint2DZone(pX, pY, pZ));
		        SendClientMessageToAll(0x00AAFFFF, string_box);

		        DropBoxInfo[id][boxLabel]  = CreateDynamic3DTextLabel("•\nCaixa Surpresa {FFFFFF}Grande", 0x00AAFFF5, pX, pY, pZ + 0.5, 15.0);
		        DropBoxInfo[id][boxType]   = ITEM_TYPE_CAIXAGRANDE;
		        DropBoxInfo[id][boxPickup] = CreateDynamicPickup(19056, 24, pX, pY, pZ);
		    }
		    case 4: {

 		        format(string_box, sizeof (string_box), "[{FFFFFF}Caixa Surpresa{00AAFF}] Uma caixa surpresa {FFFFFF}GIGANTE{00AAFF} foi derrubada em: %s",  GetPoint2DZone(pX, pY, pZ));
		        SendClientMessageToAll(0x00AAFFFF, string_box);

		        DropBoxInfo[id][boxLabel]  = CreateDynamic3DTextLabel("•\nCaixa Surpresa {FFFFFF}Gigante", 0x00AAFFF5, pX, pY, pZ + 0.5, 15.0);
		        DropBoxInfo[id][boxType]   = ITEM_TYPE_CAIXAGIGANTE;
		        DropBoxInfo[id][boxPickup] = CreateDynamicPickup(19058, 24, pX, pY, pZ);
		    }
  		}
  		return 1;
	}
	return 0;
}

stock GetBoxNameByType(type) {

	new namebox[45];

	switch (type) {

	    case ITEM_TYPE_CAIXAPEQUENA: strcat(namebox, "Caixa Surpresa Pequena");
	    case ITEM_TYPE_CAIXAMEDIA:   strcat(namebox, "Caixa Surpresa Média");
	    case ITEM_TYPE_CAIXAGRANDE:  strcat(namebox, "Caixa Surpresa Grande");
	    case ITEM_TYPE_CAIXAGIGANTE: strcat(namebox, "Caixa Surpresa Gigante");
	    case ITEM_TYPE_CAIXAGOLD:    strcat(namebox, "Caixa Surpresa Gold");
	    case ITEM_TYPE_CAIXAPLATINA: strcat(namebox, "Caixa Surpresa Platina");
	    case ITEM_TYPE_KID: 	     strcat(namebox, "Caixa Surpresa KID");
	    default: strcat(namebox, "Caixa Surpresa Desconhecida");
	}
	return namebox;
}

stock bxOnPlayerPickUpDynamicPickup(playerid, pickupid) {

	foreach(new box : IterBox) {

	    if (pickupid == DropBoxInfo[box][boxPickup]) {

	        if (isInventoryFull( playerid )) {
	            return SendClientMessage(playerid, COLOR_GREY, " Você não tem mais espaço em seu inventário!");
	        }

	        if ( DropBoxInfo[box][boxIgnore] == playerid ) {
	            return SendClientMessage(playerid, COLOR_GREY, " Você não pode pegar esta caixa, pois você mesmo a derrubou!");
	        }

		    new Float:pX, Float:pY, Float:pZ;
		    GetPlayerPos(playerid, pX, pY, pZ);

	        new string[144];

	        format(string, sizeof string, "[{FFFFFF}Caixa Surpresa{00AAFF}] %s pegou uma {FFFFFF}%s{00AAFF} que estava caída em: %s", PlayerName[playerid], GetBoxNameByType(DropBoxInfo[box][boxType]), GetPoint2DZone(pX, pY, pZ));
	        SendClientMessageToAll(0x00AAFFFF, string);
	        server_log("acaixa", string);
	        
	        SoundToAll(41601);

	        givePlayerCaixa(playerid, DropBoxInfo[box][boxType]);

	        Iter_Remove(IterBox, box);

	        DestroyDynamicPickup(DropBoxInfo[box][boxPickup]);
	        DestroyDynamic3DTextLabel(DropBoxInfo[box][boxLabel]);

	        DropBoxInfo[box][boxPickup] = -1;
	        DropBoxInfo[box][boxLabel]  = Text3D:-1;
	        
	        saveInventory(playerid);
	        return 1;
	    }
	}

	return 0;
}

CMD:derrubarcaixatx1(playerid, params[]) {

	if (PlayerInfo[playerid][pAdmin] < 3001) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não tem autorização para usar este comando!");
	}

	new boxtype;

	if (sscanf(params, "d", boxtype) || (boxtype < 1 || boxtype > 5)) return SendClientMessage(playerid, COLOR_WHITE, "{FFFFFF}USO CORRETO: {00CCFF}/derrubarcaixa [1 - 5]");

	new Float:pX, Float:pY, Float:pZ;
 	GetPlayerPos(playerid, pX, pY, pZ);
	GetXYInFrontOfPlayer(playerid, pX, pY, 4.0);

	DropBoxType(boxtype, pX, pY, pZ);

	return 1;
}

