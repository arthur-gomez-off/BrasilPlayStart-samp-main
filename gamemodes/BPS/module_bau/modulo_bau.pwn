/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                      	Módulo: Bau - Caixa de itens
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_LOOTS                   (650)
#define MAX_LOOT_ITENS              (50)
#define MAX_PLAYERS_LOOT            (5)
#define PASTA_LOOT                  ("ArquivosBPS/Caixas/caixa_%d.ini")

enum LOOT_SERVER_ENUM
{
	bool:  lootCreated,
	Float: lootX,
	Float: lootY,
	Float: lootZ,
	Float: lootA,
	
	lootOwner[MAX_PLAYER_NAME],
 	lootName[25],
	lootModel,
	lootWorld,
	lootInterior,
	lootObject,
	Text3D:lootLabel,
}

new lootInfo[MAX_LOOTS][LOOT_SERVER_ENUM];
new Iterator:IterLoot<MAX_LOOTS>;
new lootItensInfo[MAX_LOOTS][MAX_LOOT_ITENS][InventoryEnum];
new SelectLoots[MAX_PLAYERS][MAX_PLAYERS_LOOT];

stock createPlayerLoot(playerid, modelid, itemname[]="Bau Simples")
{
	new string[128],
		Float:x,
		Float:y,
		Float:z,
		Float:a;

	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, a);

	new id = createLoot(itemname, modelid, x, y, z - 0.5, a, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid), PlayerName[playerid]);

	if (id != -1)
	{
		saveLoot (id);

	    hideInventory(playerid);

	    EditDynamicObject(playerid, lootInfo[id][lootObject]);
	    
	    format(string, sizeof(string), "[LOG-BAU]: %s colocou a caixa de itens %d | pos: (%f %f %f).", PlayerName[playerid], id, x, y, z);
    	server_log("caixas", string);
	}
	return id;
}

stock createLoot(itemname[]="Bau Simples", modelid, Float:x, Float:y, Float:z, Float:a, loot_interior=0, world=0, username[]="Ninguém")
{
	new id = Iter_Free(IterLoot);
	
	if (id != -1)
	{
	    Iter_Add(IterLoot, id);
	    
	    lootInfo[id][lootCreated]	= true;
	    
	    lootInfo[id][lootX]			= x;
	    lootInfo[id][lootY]			= y;
	    lootInfo[id][lootZ]			= z;
	    lootInfo[id][lootA]			= a;
	    
	    lootInfo[id][lootModel]     = modelid;
        lootInfo[id][lootWorld]		= world;
        lootInfo[id][lootInterior]	= loot_interior;
        
        if (modelid == 1271) format(lootInfo[id][lootName], 25, "Bau Simples");
        else format(lootInfo[id][lootName], 25, itemname);
        
        lootInfo[id][lootObject]	= CreateDynamicObject(modelid, x, y, z, 0.0, 0.0, a, world, loot_interior);
        lootInfo[id][lootLabel]		= CreateDynamic3DTextLabel("_", 0xFFFFFFAA, x, y, z, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, world, loot_interior);
        format(lootInfo[id][lootOwner], MAX_PLAYER_NAME, username);

		for (new itens; itens != MAX_LOOT_ITENS; itens++)
		{
		    lootItensInfo[id][itens][item_valid]		= 0;
		    lootItensInfo[id][itens][item_type]			= 0;
		    lootItensInfo[id][itens][item_model]		= 0;
		    lootItensInfo[id][itens][item_quantia]		= 0;
		    format(lootItensInfo[id][itens][item_nome], 75, "Nenhum");
		}
		
		updateLoot(id);
	}
	return id;
}

stock addLootItem(id, type, model, nome[], quantia)
{
	for (new itens; itens != MAX_LOOT_ITENS; itens++)
	{
	    if (!lootItensInfo[id][itens][item_valid])
		{
	    	lootItensInfo[id][itens][item_valid] = 1;
	    	
	    	lootItensInfo[id][itens][item_type] = type;
	    	lootItensInfo[id][itens][item_model] = model;
	    	lootItensInfo[id][itens][item_quantia] = quantia;
	    	
	    	format(lootItensInfo[id][itens][item_nome], 75, nome);
	    	
	    	updateLoot(id, false);
	    	
	    	return true;
		}
	}
	return false;
}

stock removeLootItem(id, itemid)
{
	if (lootItensInfo[id][itemid][item_valid])
	{
	    lootItensInfo[id][itemid][item_valid] = 0;
	
	    updateLoot( id, false );
	
	    return true;
	}
	return false;
}

stock destroyLoot(id)
{
	if (Iter_Contains(IterLoot, id))
	{
	    Iter_Remove(IterLoot, id);
	    
	    DestroyDynamicObject(lootInfo[id][lootObject]);
	    DestroyDynamic3DTextLabel(lootInfo[id][lootLabel]);
	
		new file[75];
		
		format(file, sizeof (file), PASTA_LOOT, id);
		
		if (fexist(file))
		{
			fremove(file);
		}
	    return true;
	}
	return false;
}

stock removePlayerLoot(playerid, id, lootmodel)
{
	if (Iter_Contains(IterLoot, id))
	{
		switch (lootmodel)
		{
			case 19918:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Platina");
			case 14705:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Vaso");
			case 19624:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Maleta");
			case 2694:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Shoesbox");
			case 19058:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Gift (Blue)");
			default:givePlayerItem(playerid, ITEM_TYPE_BAU, lootmodel, 1, "Bau Simples");
 		}
        
        return destroyLoot(id);
	}
	return false;
}

stock saveLoot( id )
{
    if (Iter_Contains(IterLoot, id))
    {
        new pasta[128];
        new string_add[128];

        format(pasta, sizeof (pasta), PASTA_LOOT, id);

        new File: fileb = fopen(pasta, io_write);

        if (fileb)
        {
            format(string_add, sizeof (string_add), "%s|%f|%f|%f|%f|%d|%d|%d|%s\\r\n",
                lootInfo[id][lootOwner],
                lootInfo[id][lootX],
                lootInfo[id][lootY],
                lootInfo[id][lootZ],
                lootInfo[id][lootA],
                lootInfo[id][lootWorld],
                lootInfo[id][lootInterior],
				lootInfo[id][lootModel],
				lootInfo[id][lootName]);

            fwrite(fileb, string_add);

            for (new itens; itens < MAX_LOOT_ITENS; itens++)
            {
                format(string_add, sizeof (string_add), "%d|%d|%d|%s|%d\n",
                    lootItensInfo[id][itens][item_valid],
                    lootItensInfo[id][itens][item_type],
                    lootItensInfo[id][itens][item_model],
                    lootItensInfo[id][itens][item_nome],
                    lootItensInfo[id][itens][item_quantia]);

                fwrite(fileb, string_add);
            }
            fclose(fileb);
        }
        return 1;
    }
    return 0;
}

stock updateLoot(id, bool: objectPos=true)
{
	if (Iter_Contains(IterLoot, id))
	{
		if (objectPos)
		{
			SetDynamicObjectPos(lootInfo[id][lootObject], lootInfo[id][lootX], lootInfo[id][lootY], lootInfo[id][lootZ]);
			SetDynamicObjectRot(lootInfo[id][lootObject], 0.0, 0.0, lootInfo[id][lootA]);
		}

		new string[256];

		format(string, sizeof string,
		"{F0EDED}%s [ID: %d]\n\n\
		Proprietário: {9C9C9C}%s\n\
		{F0EDED}Itens: {9C9C9C}%d/%d\n\n\
		{F0EDED}Aperte a tecla {9C9C9C}ALT {F0EDED}para usar", lootInfo[id][lootName], id, lootInfo[id][lootOwner], countLootItens( id ), MAX_LOOT_ITENS);

		DestroyDynamic3DTextLabel(lootInfo[id][lootLabel]);
        lootInfo[id][lootLabel]    = CreateDynamic3DTextLabel(string, 0xFFFFFFAA, lootInfo[id][lootX], lootInfo[id][lootY], lootInfo[id][lootZ] + 0.4, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, lootInfo[id][lootWorld], lootInfo[id][lootInterior]);

		return 1;
	}
	return 0;
}

stock SetLootOwner( id, playerid ) {

	if (Iter_Contains(IterLoot, id)) {

		format(lootInfo[id][lootOwner], MAX_PLAYER_NAME, PlayerName[playerid]);

        updateLoot( id, false );

		return 1;
	}
	return 0;
}

stock IsPlayerOwnerLoot( playerid, id ) {

	if (Iter_Contains(IterLoot, id)) {

		if (!strcmp(PlayerName[playerid], lootInfo[id][lootOwner])) return 1;
	}
	return 0;
}

stock countLootItens( id ) {

	if (Iter_Contains(IterLoot, id)) {

		new count;
		
		for (new itens; itens != MAX_LOOT_ITENS; itens++) {
		
		    if (lootItensInfo[id][itens][item_valid]) {

				count ++;
		    }
		}
		
		return count;
	}
	return 0;
}

stock countPlayerLoots(playerid)
{
	new count;

	foreach(new loot : IterLoot)
	{
	    if (IsPlayerOwnerLoot( playerid, loot ))
			count ++;
	}
	return count;
}

stock loadLoot(id)
{
    Iter_Remove(IterLoot, id);

	new pasta[95];

	format(pasta, sizeof (pasta), PASTA_LOOT, id);

	if (!fexist(pasta)) return 0;

	new File: file = fopen(pasta, io_read);

	if (file)
	{
	    new string_read[9][75];
	    new string_readfile[128];

        Iter_Add(IterLoot, id);

		fread(file, string_readfile);
		split(string_readfile, string_read, '|');

	    lootInfo[id][lootX] 	   = floatstr(string_read[1]);
	    lootInfo[id][lootY] 	   = floatstr(string_read[2]);
	    lootInfo[id][lootZ] 	   = floatstr(string_read[3]);
	    lootInfo[id][lootA] 	   = floatstr(string_read[4]);

        lootInfo[id][lootWorld]    = strval(string_read[5]);
        lootInfo[id][lootInterior] = strval(string_read[6]);
        lootInfo[id][lootModel]    = strval(string_read[7]);
        format(lootInfo[id][lootName], 30, string_read[8]);

        lootInfo[id][lootObject]   = CreateDynamicObject(lootInfo[id][lootModel], lootInfo[id][lootX], lootInfo[id][lootY], lootInfo[id][lootZ], 0.0, 0.0, lootInfo[id][lootA], lootInfo[id][lootWorld], lootInfo[id][lootInterior]);
        lootInfo[id][lootLabel]    = CreateDynamic3DTextLabel("_", 0xFFFFFFAA, lootInfo[id][lootX], lootInfo[id][lootY], lootInfo[id][lootZ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, lootInfo[id][lootWorld], lootInfo[id][lootInterior]);
        format(lootInfo[id][lootOwner], MAX_PLAYER_NAME, string_read[0]);

		for (new itens; itens != MAX_LOOT_ITENS; itens++)
		{
			fread(file, string_readfile);

			split(string_readfile, string_read, '|');

	    	lootItensInfo[id][itens][item_valid] = strval(string_read[0]);

	    	lootItensInfo[id][itens][item_type] = strval(string_read[1]);
	    	lootItensInfo[id][itens][item_model] = strval(string_read[2]);
	    	lootItensInfo[id][itens][item_quantia] = strval(string_read[4]);

	    	format(lootItensInfo[id][itens][item_nome], 75, string_read[3]);
		}
		
		updateLoot(id);

	    fclose(file);
	}
	return true;
}


stock loadLoots()
{
	for (new loot; loot != MAX_LOOTS; loot++)
	{
	    loadLoot(loot);
	}
	printf("[Baús]: %d caixas de itens foram carregadas...", Iter_Count(IterLoot));
}

stock GetPlayerBau(playerid)
{
	new Float:
		bau_dist = 999999.0;
	new bau_id   = -1;
	
	foreach(new id : IterLoot)
	{
	    if (GetPlayerInterior(playerid) != lootInfo[id][lootInterior] || GetPlayerVirtualWorld(playerid) != lootInfo[id][lootWorld])
			continue;
	
		new Float:dist = GetPlayerDistanceFromPoint(playerid, lootInfo[id][lootX], lootInfo[id][lootY], lootInfo[id][lootZ]);
		
		if (dist > 1.5000) continue;
		
		if (dist < bau_dist)
		{
		    bau_dist = dist;
		    bau_id   = id;
		}
	}
	return bau_id;
}

/*CMD:destruirbau(playerid)
{
	if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não está autorizado a usar este comando.");

	new x = GetPlayerBau(playerid);

	if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de uma caixa de itens!");
	
	new string[250];
	
	mysql_format(mySQL_Server, string, sizeof(string), "INSERT INTO `celular_correio` (`para`,`modelo`,`quantidade`,`nome`) VALUES ('%e', 35, '%i', '1', '%e')",
	lootInfo[x][lootOwner], lootInfo[x][lootModel], lootInfo[x][lootName]);
	mysql_query(mySQL_Server, string);

 	for (new itens; itens != MAX_LOOT_ITENS; itens++)
	{
  		if (lootItensInfo[x][itens][item_valid])
		{
		 	mysql_format(mySQL_Server, string, sizeof(string), "INSERT INTO `celular_correio` (`para`,`tipo`,`modelo`,`quantidade`,`nome`) VALUES ('%e', '%i', '%i', '%i', '%e')",
	 		lootInfo[x][lootOwner], lootItensInfo[x][itens][item_type], lootItensInfo[x][itens][item_model], lootItensInfo[x][itens][item_quantia], lootItensInfo[x][itens][item_nome]);
	 		mysql_tquery(mySQL_Server, string, "","");
		}
	}

	destroyLoot(x);

	format(string, sizeof(string), "Admin: %s destruiu uma caixa de itens de %s (%f %f %f).", PlayerName[playerid], lootInfo[x][lootOwner], lootInfo[x][lootX], lootInfo[x][lootY], lootInfo[x][lootZ]);
    AdminChatToAll(COLOR_LIGHTRED,string,1);
	server_log("caixas", string);

	return 1;
}*/

CMD:bau(playerid, params[])
{
	if (isnull(params))
	{
	    if (PlayerInfo[playerid][pAdmin] > 3000) SendClientMessage(playerid, -1, "Administração: Destruir | SetarDono | Ir | Trazer");
	    SendClientMessage(playerid, 0xBBBBBBFF, "Modo de uso: /bau (nome | lista abaixo)");
	    return SendClientMessage(playerid, -1, "Nomes disponíveis: Ajuda | Localizar");
	}
	
	new string[128], null[25];

	if (strfind(params, "ajuda", true) != -1)
	{
	    SendClientMessage(playerid, -1, " ");
	    SendClientMessage(playerid, -1, "Algumas informações:");
	    SendClientMessage(playerid, -1, "O bau (caixa de itens) serve para guardar {FFFF00}50{FFFFFF} itens de seu inventário");
        SendClientMessage(playerid, -1, "Você pode revende-lo á outros jogadores, comando para anunciar {FFFF00}/an{FFFFFF}.");
        SendClientMessage(playerid, -1, "Você pode montar seu bau (caixa de itens) no chão onde você estiver usando ele no inventário");
		SendClientMessage(playerid, -1, "Jogadores que são VIP/Sócio podem montar mais que 1 caixa de itens no jogo! Confira: /vip");
		SendClientMessage(playerid, 0xFF0000AA, "OBS: {FFFFFF}Você não pode colocar sua caixa de itens em qualquer lugar, leia no fórum.");
	}
	
	else if (strfind(params, "setardono", true) != -1)
	{
        if (PlayerInfo[playerid][pAdmin] < 3001) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

		new x = GetPlayerBau(playerid);
		if (x == -1) return SendClientMessage(playerid, -1, "Você não está próximo a uma caixa de itens.");

		if (sscanf(params, "s[25]u", null, giveplayerid)) return SendClientMessage(playerid, -1, "Modo de uso: /bau setardono (id do jogador)");

		if (!IsPlayerConnected(giveplayerid) || !playerLogado[giveplayerid]) return SendClientMessage(playerid, -1, "O jogador não está conectado/logado no servidor.");

		format(string, sizeof(string), "* Você deu a caixa de itens %d para o jogador %s(%d).", x, PlayerName[giveplayerid], giveplayerid);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
		
		format(string, sizeof(string), "* Administrador %s deu a caixa de itens %d para você.", PlayerName[playerid], x);
		SendClientMessage(giveplayerid, COLOR_LIGHTBLUE, string);

		format(string, sizeof(string), "[LOG-BAU]: %s setou a caixa de itens %d de %s para %s.", PlayerName[playerid], x, lootInfo[x][lootOwner], PlayerName[giveplayerid]);
		server_log("caixas", string);

		SetLootOwner(x, giveplayerid);
	}
	else if (!strcmp(params, "localizar", true))
	{
		new player_bau;
		MEGAString [0] = EOS;
		strcat(MEGAString, "ID Baú\tItens Baú\tWorld\tInterior\n");

		for(new loot; loot < MAX_LOOTS; loot++) {

            if (IsPlayerOwnerLoot(playerid, loot)) {

		       	format(string, sizeof string, "{7D8084}Baú %d\t{7D8084}%d/%d {DBDCE0}Itens\t{7D8084}%d\t{7D8084}%d\n",
				loot, countLootItens(loot), MAX_LOOT_ITENS, lootInfo[loot][lootWorld], lootInfo[loot][lootInterior]);
				strcat(MEGAString, string);

		        SelectLoots[playerid][player_bau] = loot;
		        player_bau ++;
		    }
		}

		ShowPlayerDialog(playerid, 88, DIALOG_STYLE_TABLIST_HEADERS, "Localizar seus baús", MEGAString, "Localizar", "Fechar");
	} else if (strfind(params, "ir", true) != -1) {
	
		if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

		new idcaixa;
		if (sscanf(params, "s[25]d", null, idcaixa)) return SendClientMessage(playerid, -1, "Modo de uso: /bau ir (id da caixa de itens)");

		if (idcaixa < 0 || idcaixa >= MAX_LOOTS) {
		    format(string, sizeof string, "O número mínimo de caixa é 0 e o número máximo é %d.", MAX_LOOTS - 1);
		    return SendClientMessage(playerid, COLOR_LIGHTRED, string);
		}

		SetPlayerInterior(playerid, lootInfo[idcaixa][lootInterior]);
		SetPlayerVirtualWorld(playerid, lootInfo[idcaixa][lootWorld]);

		SetPlayerPos(playerid, lootInfo[idcaixa][lootX], lootInfo[idcaixa][lootY], lootInfo[idcaixa][lootZ]);

		format(string, sizeof string, "Você foi teleportado até a caixa de itens [ID: %d].", idcaixa);
	 	SendClientMessage(playerid, COLOR_GREY, string);
	 	
	}
	else if (strfind(params, "trazer", true) != -1)
	{
		if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

		new idcaixa;
		if (sscanf(params, "s[25]d", null, idcaixa)) return SendClientMessage(playerid, -1, "Modo de uso: /bau trazer (id da caixa de itens)");

	    new Float:x, Float:y, Float:z;
	    GetPlayerPos(playerid, x, y, z);

	 	lootInfo[idcaixa][lootX] 			= x;
	    lootInfo[idcaixa][lootY] 			= y;
	    lootInfo[idcaixa][lootZ] 			= z;
	    lootInfo[idcaixa][lootWorld]    	= GetPlayerVirtualWorld(playerid);
        lootInfo[idcaixa][lootInterior] 	= GetPlayerInterior(playerid);

		updateLoot(idcaixa, true), saveLoot(idcaixa);
		
		format(string, sizeof string, "Você trouxe a caixa de itens [ID: %d].", idcaixa);
	 	SendClientMessage(playerid, COLOR_GREY, string);
	
	} else {
	    SendClientMessage(playerid, -1, "Nomes disponíveis: Ajuda | Localizar");
	    if (PlayerInfo[playerid][pAdmin] > 3000) SendClientMessage(playerid, -1, "Administração: Destruir | SetarDono | Ir | Trazer");
	}
	return true;
}

stock showDialogLoot(playerid)
{
	ShowPlayerDialog(playerid, 4263, DIALOG_STYLE_TABLIST, "Escolha uma opção",
	"Guardar item\t{AAAAAA}Guardar um item do seu inventário na caixa\n\
	Pegar item\t{AAAAAA}Pegar um item que está guardado na caixa\n\
	Mover caixa\t{AAAAAA}Editar a posição atual da caixa de itens\n\
	Desmontar caixa\t{AAAAAA}Guardar a caixa no inventário, ela precisa estar vazia", "Selecionar", "Fechar");
}

stock listPlayerItens(playerid) {

  	MEGAString[0] = EOS;

    new string_add[56];

    strcat(MEGAString, "Nome do item\tQuantidade\n");

    for (new item; item != MAX_ITENS_INVENTARIO; item++)
	{
		if (InventarioInfo[playerid][item][item_valid])
		{
			format(string_add, sizeof (string_add), "%s\t%d\n", InventarioInfo[playerid][item][item_nome], InventarioInfo[playerid][item][item_quantia]);
   		} else {
			format(string_add, sizeof (string_add), "{AAAAAA}Nenhum\n");
   		}
     	strcat(MEGAString, string_add);
	}
	return ShowPlayerDialog(playerid, 8784, DIALOG_STYLE_TABLIST_HEADERS, " Escolha um item para guardar na caixa", MEGAString, "Guardar", "Voltar");
}

stock listBoxItens(playerid, id)
{
	if (Iter_Contains(IterLoot, id))
	{
	    MEGAString[0] = EOS;
	
	    new string_add[128];
	    
	    strcat(MEGAString, "Nome do item\tQuantidade\n");
	    
	    for (new item; item != MAX_LOOT_ITENS; item++) {
	    
	        if (lootItensInfo[id][item][item_valid]) {
	        
	            format(string_add, sizeof (string_add), "%s\t%d\n", lootItensInfo[id][item][item_nome], lootItensInfo[id][item][item_quantia]);
	        } else {
	        
	            format(string_add, sizeof (string_add), "{AAAAAA}Nenhum\n");
	        }
	        strcat(MEGAString, string_add);
	    }
	    
	    return ShowPlayerDialog(playerid, 8741, DIALOG_STYLE_TABLIST_HEADERS, "Itens dentro desta caixa", MEGAString, "Pegar", "Voltar");
	}
	return false;
}

