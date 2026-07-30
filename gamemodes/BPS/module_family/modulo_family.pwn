/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Project City
                              ® 2012 - 2016
                             Módulo: Famílias
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_FAMILYS         (20)
#define MAX_FAMILY_MEMBERS  (25)
#define MAX_FAMILY_NAME     (24)
#define MAX_FAMILY_CARS     (5)
#define FAMILY_FOLDER       ("ArquivosBPS/family/family_%d.ini")

enum familyEnum {

	// Nome da família
	familyName[MAX_FAMILY_NAME],

	// Líder da família
	familyLeader[MAX_PLAYER_NAME],

	// Sub Líder da família
	familySubLeader[MAX_PLAYER_NAME],

	// Spawm da família
	Float: familySpawn[4],

	// Interior do spawn
	familyInterior,

	// Virtual do spawn
	familyWorld,

	// Dinheiro
	familyMoney,

	// Pickup
	familyPickup,

	// 3DText Label
	Text3D:familyLabel,
	
	familyVencimento,
}
enum familiCarrosEnum {

	familyVehId,
	familyVehModel,
	Float:familyVehPos[4],
}

new familyInfo		   [MAX_FAMILYS][familyEnum];
new familyMembers	   [MAX_FAMILYS][MAX_FAMILY_MEMBERS][MAX_PLAYER_NAME];
new familyVehInfo	   [MAX_FAMILYS][MAX_FAMILY_CARS][familiCarrosEnum];
new Iterator:IterFamily<MAX_FAMILYS>;
new SelectFamily       [MAX_PLAYERS][MAX_FAMILYS];

stock createFamily(fNome[], Float:fSpawnX, Float:fSpawnY, Float:fSpawnZ, Float:fSpawnA=0.0, fInterior=0, fWorld=0, famLeader[]="Ninguém") {

	new id = Iter_Free(IterFamily);

	if ( id != -1 ) {

	    Iter_Add(IterFamily, id);

		format(familyInfo[id][familyName],   MAX_FAMILY_NAME, fNome);
		format(familyInfo[id][familyLeader], MAX_PLAYER_NAME, famLeader);
		format(familyInfo[id][familySubLeader], MAX_PLAYER_NAME, "Ninguém");

		familyInfo[id][familySpawn][0] = fSpawnX;
		familyInfo[id][familySpawn][1] = fSpawnY;
		familyInfo[id][familySpawn][2] = fSpawnZ;
		familyInfo[id][familySpawn][3] = fSpawnA;

		familyInfo[id][familyInterior] = fInterior;
		familyInfo[id][familyWorld]    = fWorld;
		familyInfo[id][familyMoney]    = 0;
		
		familyInfo[id][familyVencimento] = getdate() + 30;

		new string[75];

		format(string, sizeof string, "HQ da família %s", fNome);
		familyInfo[id][familyLabel] = CreateDynamic3DTextLabel(string, 0xFFAA00F6, fSpawnX, fSpawnY, fSpawnZ, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, fWorld, fInterior);
		familyInfo[id][familyPickup]= CreateDynamicPickup(1314, 24, fSpawnX, fSpawnY, fSpawnZ, fWorld, fInterior);

		for (new members; members < MAX_FAMILY_MEMBERS; members++) {
		    format(familyMembers[id][members], MAX_PLAYER_NAME, "Ninguém");
		}
		for (new veh; veh != MAX_FAMILY_CARS; veh++) {
		    familyVehInfo[id][veh][familyVehId]    = INVALID_VEHICLE_ID;
		    familyVehInfo[id][veh][familyVehModel] = 0;
  		}
		saveFamily( id );
	}
	return id;
}

stock saveFamily( id ) {

	if (Iter_Contains(IterFamily, id)) {

		new pasta[75];
		new string[90];

		format(pasta, sizeof pasta, FAMILY_FOLDER, id);

		new File: file = fopen(pasta, io_write);

		if (file) {

		    format(string, sizeof string, "%s|null\n", familyInfo[id][familyName]);
		    fwrite(file, string);
		    format(string, sizeof string, "%s|null\n", familyInfo[id][familyLeader]);
		    fwrite(file, string);
		    format(string, sizeof string, "%f|%f|%f|%f|%d|%d|%d|%d\n",
			familyInfo[id][familySpawn][0], familyInfo[id][familySpawn][1], familyInfo[id][familySpawn][2], familyInfo[id][familySpawn][3],
			familyInfo[id][familyInterior], familyInfo[id][familyWorld], familyInfo[id][familyMoney], familyInfo[id][familyVencimento]);
		    fwrite(file, string);

			for (new members; members < MAX_FAMILY_MEMBERS; members++) {
		    	format(string, sizeof string, "%s|null\n", familyMembers[id][members]);
		    	fwrite(file, string);
			}
			for (new veh; veh < MAX_FAMILY_CARS; veh++) {
		    	format(string, sizeof string, "%d|%f|%f|%f|%f\n", familyVehInfo[id][veh][familyVehModel],
				familyVehInfo[id][veh][familyVehPos][0],familyVehInfo[id][veh][familyVehPos][1],familyVehInfo[id][veh][familyVehPos][2],familyVehInfo[id][veh][familyVehPos][3]);
		    	fwrite(file, string);
			}
			format(string, sizeof string, "%s|null\n", familyInfo[id][familySubLeader]);
		    fwrite(file, string);

		    fclose(file);

		    return 1;
		}
	}
	return 0;
}

stock destroyFamily( id ) {

	if (Iter_Contains(IterFamily, id)) {

		Iter_Remove(IterFamily, id);

		DestroyDynamic3DTextLabel(familyInfo[id][familyLabel]);
		DestroyDynamicPickup(familyInfo[id][familyPickup]);

		new pasta[75];

		format(pasta, sizeof pasta, FAMILY_FOLDER, id);

		if (fexist(pasta)) fremove(pasta);

		for (new veh; veh < MAX_FAMILY_CARS; veh++) {

		   	if (familyVehInfo[id][veh][familyVehModel] != 0) {

		   	    DestroyVehicle(familyVehInfo[id][veh][familyVehId]);
		   	    familyVehInfo[id][veh][familyVehId] = INVALID_VEHICLE_ID;
		   	}
		}
		return 1;
	}
	return 0;
}


stock loadFamily( id ) {

	Iter_Remove(IterFamily, id);

	new pasta[75];

	format(pasta, sizeof pasta, FAMILY_FOLDER, id);

	if (!fexist(pasta)) return 0;

	new File: file = fopen(pasta, io_read);

	if (file) {

	    Iter_Add(IterFamily, id);

	    new string[75];
	    new string_read[8][MAX_PLAYER_NAME];

	    fread(file, string);
	    split(string, string_read, '|');
	    format(familyInfo[id][familyName],   MAX_FAMILY_NAME, string_read[0]);

	    fread(file, string);
	    split(string, string_read, '|');
	    format(familyInfo[id][familyLeader], MAX_PLAYER_NAME, string_read[0]);

	    fread(file, string);
	    split(string, string_read, '|');
	    familyInfo[id][familySpawn][0] = floatstr(string_read[0]);
	    familyInfo[id][familySpawn][1] = floatstr(string_read[1]);
	    familyInfo[id][familySpawn][2] = floatstr(string_read[2]);
	    familyInfo[id][familySpawn][3] = floatstr(string_read[3]);
	    familyInfo[id][familyInterior] = strval  (string_read[4]);
	    familyInfo[id][familyWorld]    = strval  (string_read[5]);
	    familyInfo[id][familyMoney]    = strval  (string_read[6]);
	    familyInfo[id][familyVencimento]= strval  (string_read[7]);

		format(string, sizeof string, "HQ da família %s", familyInfo[id][familyName]);
		familyInfo[id][familyLabel] = CreateDynamic3DTextLabel(string, 0xFFAA00F6, floatstr(string_read[0]), floatstr(string_read[1]), floatstr(string_read[2]), 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, familyInfo[id][familyWorld], familyInfo[id][familyInterior]);
		familyInfo[id][familyPickup]= CreateDynamicPickup(1314, 24, floatstr(string_read[0]), floatstr(string_read[1]), floatstr(string_read[2]), familyInfo[id][familyWorld], familyInfo[id][familyInterior]);

		for (new members; members < MAX_FAMILY_MEMBERS; members++) {
		    fread(file, string);
		    split(string, string_read, '|');
		   	format(familyMembers[id][members], MAX_PLAYER_NAME, string_read[0]);
		}
		for (new veh; veh < MAX_FAMILY_CARS; veh++) {

		    fread(file, string);
		    split(string, string_read, '|');
		    familyVehInfo[id][veh][familyVehModel]  = strval(string_read[0]);
		    familyVehInfo[id][veh][familyVehPos][0] = floatstr(string_read[1]);
		    familyVehInfo[id][veh][familyVehPos][1] = floatstr(string_read[2]);
		    familyVehInfo[id][veh][familyVehPos][2] = floatstr(string_read[3]);
		    familyVehInfo[id][veh][familyVehPos][3] = floatstr(string_read[4]);
		}

	    fread(file, string);
	    split(string, string_read, '|');

	    if (strlen(string_read[0]) < 3)
	        format(string_read[0], 24, "Ninguém");

	    format(familyInfo[id][familySubLeader], MAX_PLAYER_NAME, string_read[0]);

		spawnFamilyCars( id );

		fclose(file);

	    return 1;
	}
	return 0;
}

stock loadFamilys() {

	for(new id; id != MAX_FAMILYS; id++) {

	    loadFamily ( id );
	}
	printf("FAMÍLIAS: %d famílias carregadas!", Iter_Count(IterFamily));
}

stock spawnFamilyCars( id ) {

	for (new veh; veh < MAX_FAMILY_CARS; veh++) {

		if (familyVehInfo[id][veh][familyVehModel] != 0) {

            familyVehInfo[id][veh][familyVehId] = AddStaticVehicleEx(familyVehInfo[id][veh][familyVehModel],
			familyVehInfo[id][veh][familyVehPos][0],familyVehInfo[id][veh][familyVehPos][1],familyVehInfo[id][veh][familyVehPos][2],familyVehInfo[id][veh][familyVehPos][3], -1, -1, -1);
		} else {
		    familyVehInfo[id][veh][familyVehId] = INVALID_VEHICLE_ID;
		}
	}
}

stock setFamilyCar(id, slot, model, Float:cSpawnX, Float:cSpawnY, Float:cSpawnZ, Float:cSpawnA) {

	if (slot < 0 || slot >= MAX_FAMILY_CARS) return 0;

 	familyVehInfo[id][slot][familyVehModel] = model;

    familyVehInfo[id][slot][familyVehPos][0] = cSpawnX;
    familyVehInfo[id][slot][familyVehPos][1] = cSpawnY;
    familyVehInfo[id][slot][familyVehPos][2] = cSpawnZ;
    familyVehInfo[id][slot][familyVehPos][3] = cSpawnA;

	if (familyVehInfo[id][slot][familyVehId] != INVALID_VEHICLE_ID) {
 		DestroyVehicle(familyVehInfo[id][slot][familyVehId]);
	}

	familyVehInfo[id][slot][familyVehId] = AddStaticVehicleEx(familyVehInfo[id][slot][familyVehModel],
	familyVehInfo[id][slot][familyVehPos][0],familyVehInfo[id][slot][familyVehPos][1],familyVehInfo[id][slot][familyVehPos][2],familyVehInfo[id][slot][familyVehPos][3], -1, -1, -1);

    saveFamily( id );

	return 1;
}

stock setFamilySpawn(id, Float:fSpawnX, Float:fSpawnY, Float:fSpawnZ, Float:fSpawnA=0.0, fInterior=0, fWorld=0) {

	if (Iter_Contains(IterFamily, id)) {

		familyInfo[id][familySpawn][0] = fSpawnX;
		familyInfo[id][familySpawn][1] = fSpawnY;
		familyInfo[id][familySpawn][2] = fSpawnZ;
		familyInfo[id][familySpawn][3] = fSpawnA;

		familyInfo[id][familyInterior] = fInterior;
		familyInfo[id][familyWorld]    = fWorld;

		DestroyDynamic3DTextLabel(familyInfo[id][familyLabel]);
		DestroyDynamicPickup(familyInfo[id][familyPickup]);

		new string[75];
		format(string, sizeof string, "HQ da família %s", familyInfo[id][familyName]);
		familyInfo[id][familyLabel] = CreateDynamic3DTextLabel(string, 0xFFAA00F6, fSpawnX, fSpawnY, fSpawnZ, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, fWorld, fInterior);
		familyInfo[id][familyPickup]= CreateDynamicPickup(1314, 24, fSpawnX, fSpawnY, fSpawnZ, fWorld, fInterior);

		saveFamily( id );

		return 1;
	}
	return 0;
}

stock sendFamilyMsg(id, color, fMessage[]) {

	if (Iter_Contains(IterFamily, id)) {

		foreach(new playerid : Player) {

		    if (getPlayerFamily( playerid ) == id) {
		        SendClientMessage(playerid, color, fMessage);
		    }
		}

		return 1;
	}
	return 0;
}

stock addFamilyMember( id, membernick[] ) {

	if (Iter_Contains(IterFamily, id)) {

		for (new members; members < MAX_FAMILY_MEMBERS; members++) {

			if (!strcmp(familyMembers[id][members], "Ninguém")) {

				format(familyMembers[id][members], MAX_PLAYER_NAME, membernick);

				saveFamily( id );
		    	return 1;
			}
		}
	}
	return 0;
}

stock removeFamilyMember( id, membernick[] ) {

	if (Iter_Contains(IterFamily, id)) {

		if (!strcmp(familyInfo[id][familySubLeader], membernick)) {
		    format(familyInfo[id][familySubLeader], 24, "Ninguém");
		}
		for (new members; members < MAX_FAMILY_MEMBERS; members++) {

			if (!strcmp(familyMembers[id][members], membernick)) {

				format(familyMembers[id][members], MAX_PLAYER_NAME, "Ninguém");

				saveFamily( id );
		    	return 1;
			}
		}
	}
	return 0;
}

stock removeFamilyMemberId( id, memberid ) {

	if (memberid < 0 || memberid >= MAX_FAMILY_MEMBERS) return 0;

	if (Iter_Contains(IterFamily, id)) {

		if (!strcmp(familyMembers[id][memberid], "Ninguém")) {
		    return 0;
		}

		if (!strcmp(familyInfo[id][familySubLeader], familyMembers[id][memberid])) {
		    format(familyInfo[id][familySubLeader], 24, "Ninguém");
		}

		format(familyMembers[id][memberid], MAX_PLAYER_NAME, "Ninguém");

		saveFamily( id );
	 	return 1;
	}
	return 0;
}

stock GetVehicleFamily( vehicleid ) {

	if (vehicleid == INVALID_VEHICLE_ID) return 0;

	foreach(new id : IterFamily) {

    	for (new veh; veh < MAX_FAMILY_CARS; veh++) {

		   	if (familyVehInfo[id][veh][familyVehModel] != 0 && familyVehInfo[id][veh][familyVehId] == vehicleid) {
				return id;
			}
		}
	}

	return -1;
}

stock IsPlayerInRangeOfFamily( playerid, id, Float:range = 40.0 ) {

	if (Iter_Contains(IterFamily, id)) {

		if (IsPlayerInRangeOfPoint(playerid, range, familyInfo[id][familySpawn][0], familyInfo[id][familySpawn][1], familyInfo[id][familySpawn][2])) {
		    return 1;
		}
	}
	return 0;
}

stock showFamilyCommands(playerid) {

	MEGAString[0] = EOS;

	strcat(MEGAString, "{00AAFF}Uso correto do comando: {FFFFFF}/familia [Nome]\n\n");
	strcat(MEGAString, "{AAAAAA}Nomes disponíveis:\n");
	strcat(MEGAString, "{00AAFF}• Ajuda:    \t{AAAAAA}Mostra os comandos da família\n");
	strcat(MEGAString, "{00AAFF}• Criar:    \t{AAAAAA}Usado para criar uma família\n");
	strcat(MEGAString, "{00AAFF}• DarSub:   \t{AAAAAA}Promove alguém para sub-lider\n");
	strcat(MEGAString, "{00AAFF}• Nome:     \t{AAAAAA}Trocar nome da família | {00FF00}5,000{AAAAAA} cash\n");
	strcat(MEGAString, "{00AAFF}• Info:     \t{AAAAAA}Usado para ver as informações da família\n");
	strcat(MEGAString, "{00AAFF}• Depositar:\t{AAAAAA}Para depositar dinheiro ao cofre da família\n");
	strcat(MEGAString, "{00AAFF}• Sacar:    \t{AAAAAA}Para sacar dinheiro do cofre da família\n");
	strcat(MEGAString, "{00AAFF}• Spawn:    \t{AAAAAA}Setar o local de spawn da família\n");
	strcat(MEGAString, "{00AAFF}• Carro:    \t{AAAAAA}Usado para comprar um carro para a família\n");
	strcat(MEGAString, "{00AAFF}• Convidar: \t{AAAAAA}Usado para convidar alguém para a família\n");
	strcat(MEGAString, "{00AAFF}• Expulsar: \t{AAAAAA}Usado para expulsar alguém da família\n");
	strcat(MEGAString, "{00AAFF}• Limpar:   \t{AAAAAA}Usado para limpar a vaga de um membro da família\n");
	strcat(MEGAString, "{00AAFF}• Destruir: \t{AAAAAA}Usado para destruir a família\n");
	strcat(MEGAString, "{00FF00}• Renovar: \t{AAAAAA}Novo comando para renovar família!\n");

	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "Comandos da família", MEGAString, "Fechar", "");
}

stock showFamilyInfo( playerid, id , bool:infoOnly = true ) {

	if (Iter_Contains(IterFamily, id)) {

	    new string[128];
	    MEGAString[0] = EOS;

	    format(string, sizeof string, "{00AAFF}\t\tFamília: {FFFFFF}%s\n\n", familyInfo[id][familyName]);
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Líder da família: {FFFFFF}%s %s\n", familyInfo[id][familyLeader], IsPlayerOnline(familyInfo[id][familyLeader]) ? ("{00AA00}[Online]") : ("{AAAAAA}[Offline]"));
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Sub-Líder da família: {FFFFFF}%s %s\n\n", familyInfo[id][familySubLeader], IsPlayerOnline(familyInfo[id][familySubLeader]) ? ("{00AA00}[Online]") : ("{AAAAAA}[Offline]"));
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Spawn da família: {FFFFFF}%.4f, %.4f, %.4f\n", familyInfo[id][familySpawn][0], familyInfo[id][familySpawn][1], familyInfo[id][familySpawn][2]);
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Interior: {FFFFFF}%d\n", familyInfo[id][familyInterior]);
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}World: {FFFFFF}%d\n", familyInfo[id][familyWorld]);
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Dinheiro: {FFFFFF}$%s\n", FormatGrana(familyInfo[id][familyMoney]));
	    strcat(MEGAString, string);
	    format(string, sizeof string, "{00AAFF}Vencimento: {FFFFFF}%d dias restantes\n\n", familyInfo[id][familyVencimento] - getdate());
	    strcat(MEGAString, string);

	    strcat(MEGAString, "{AAAAAA}Carros da família:\n");

		for (new veh; veh < MAX_FAMILY_CARS; veh++) {

			if (familyVehInfo[id][veh][familyVehModel] != 0) {

	    		format(string, sizeof string, "{00AAFF}Veículo %d: {FFFFFF}%s\n", veh + 1, getVehicleModelName(familyVehInfo[id][veh][familyVehModel]));
	    		strcat(MEGAString, string);
	        } else {

	    		format(string, sizeof string, "{00AAFF}Veículo %d: {FFFFFF}Nenhum\n", veh + 1);
	    		strcat(MEGAString, string);
	        }
		}

	    strcat(MEGAString, "\n{AAAAAA}Membros da família:\n");

		for (new members; members < MAX_FAMILY_MEMBERS; members++) {

	    	format(string, sizeof string, "%s\t{00AAFF}Vaga %02d: {FFFFFF}%s\n", IsPlayerOnline(familyMembers[id][members]) ? ("{00AA00}[Online]") : ("{AAAAAA}[Offline]"), members + 1, familyMembers[id][members]);
	    	strcat(MEGAString, string);
		}

		if (infoOnly) {
			ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "Informações da família", MEGAString, "Fechar", "");
		} else {
		    ShowPlayerDialog(playerid, 250, DIALOG_STYLE_MSGBOX, "Informações da família", MEGAString, "Localizar HQ", "Voltar");
		}
		return 1;
	}
	return 0;
}

stock getPlayerFamily(playerid) {

	foreach(new id : IterFamily) {

	    if (!strcmp(familyInfo[id][familyLeader], PlayerName[playerid])) {

	        return id;
	    }

		for (new members; members < MAX_FAMILY_MEMBERS; members++) {

			if (!strcmp(familyMembers[id][members], PlayerName[playerid])) {

		    	return id;
			}
		}
	}
	return -1;
}

stock IsFamilyExist( familynome[] ) {

	foreach(new id : IterFamily) {

	    if (!strcmp(familynome, familyInfo[id][familyName], true)) return 1;
	}
	return 0;
}

stock listFamilyCars( playerid, id ) {

	if (Iter_Contains(IterFamily, id)) {

		new string[75];
		MEGAString[0] = EOS;

		strcat(MEGAString, "Veículo\tNome\tCusto de compra/troca\n");

		for (new veh; veh < MAX_FAMILY_CARS; veh++) {

			if (familyVehInfo[id][veh][familyVehModel] != 0) {

	    		format(string, sizeof string, "{00AAFF}Veículo %d:\t{FFFFFF}%s\t{00AA00}$100.000\n", veh + 1, getVehicleModelName(familyVehInfo[id][veh][familyVehModel]));
	    		strcat(MEGAString, string);
	        } else {

	    		format(string, sizeof string, "{00AAFF}Veículo %d:\t{FFFFFF}Nenhum\t{00AA00}$5.000.000\n", veh + 1);
	    		strcat(MEGAString, string);
	        }
		}
		ShowPlayerDialog(playerid, 9252, DIALOG_STYLE_TABLIST_HEADERS, "Escolha um slot para comprar/trocar de carro", MEGAString, "Selecionar", "Fechar");

		return 1;
	}
	return 0;
}

stock listFamilys( playerid ) {

	new string[128];
	MEGAString[0] = EOS;

	new familyid;

	strcat(MEGAString, "Id  Nome da família\tLíder da família\tStatus\n");

	foreach(new id : IterFamily) {

	    format(string, sizeof string, "%02d  %s\t%s\t%s\n", id, familyInfo[id][familyName], familyInfo[id][familyLeader], IsPlayerOnline(familyInfo[id][familyLeader]) ? ("{00AA00}Online") : ("{AAAAAA}Offline"));
	    strcat(MEGAString, string);

	    SelectFamily[playerid][familyid] = id;
	    familyid ++;
	}

	if (familyid) {
	    ShowPlayerDialog(playerid, 9842, DIALOG_STYLE_TABLIST_HEADERS, " Famílias do servidor", MEGAString, "Informações", "Fechar");
	} else {
	    SendClientMessage(playerid, COLOR_LIGHTRED, "* Nenhuma família foi criada no servidor!");
	}
}

stock IsPlayerOwnerFamily( playerid, id ) {

	if (Iter_Contains(IterFamily, id)) {

		if (!strcmp(PlayerName[playerid], familyInfo[id][familyLeader])) {
		    return 1;
		}
	}
	return 0;
}

stock IsPlayerOwnerFamilyEx( playerid, id ) {

	if (Iter_Contains(IterFamily, id)) {

		if (!strcmp(PlayerName[playerid], familyInfo[id][familySubLeader])) {
		    return 1;
		}

		if (!strcmp(PlayerName[playerid], familyInfo[id][familyLeader])) {
		    return 1;
		}
	}
	return 0;
}


stock setPlayerFamilySpawn( playerid, id ) {

	if (Iter_Contains(IterFamily, id)) {

		SetPlayerPos(playerid, familyInfo[id][familySpawn][0], familyInfo[id][familySpawn][1], familyInfo[id][familySpawn][2]);
		SetPlayerFacingAngle(playerid, familyInfo[id][familySpawn][3]);
		SetPlayerInterior(playerid, familyInfo[id][familyInterior]);
		SetPlayerVirtualWorld(playerid, familyInfo[id][familyWorld]);

		return 1;
	}
	return 0;
}

CMD:ajudafamilia(playerid) {

	SendClientMessage(playerid, -1, "Comandos da família:");
	SendClientMessage(playerid, COLOR_GRAD1, "/familias /familia /aceitarfamilia /sairfamilia");
	SendClientMessage(playerid, COLOR_GRAD1, "OBS: Para falar no chat da família, use {FFFFFF}@ [Texto]");

	return 1;
}

CMD:familias(playerid) {

    listFamilys( playerid );
	return 1;
}

CMD:familia(playerid, params[]) {

	if (isnull(params)) {

	    showFamilyCommands(playerid);
	    return 1;
	}

	new string[128], null[75];
	new Float:x, Float:y, Float:z, Float:ang;

 	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, ang);

	if (strfind(params, "Ajuda", true) != -1) {
        showFamilyCommands(playerid);
	}
	else if (strfind(params, "Criar", true) != -1) {

	    if (!GetPVarInt(playerid, "FamilyAutorizado")) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está autorizado a criar uma família, peça autorização a um administrador!");
	    }

	    if (PlayerInfo[playerid][pLevel] < 15) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você precisa ser nível 15 para criar uma família!");
	    }

	    new nomefamily[MAX_FAMILY_NAME];

	    if(sscanf(params, "s[75]s[24]", null, nomefamily)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Criar [Nome]");
	    }

	    if (strlen(nomefamily) >= MAX_FAMILY_NAME) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* O nome da família está muito grande!");
	    }

	    if (IsFamilyExist(nomefamily)) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Já existe uma família com o mesmo nome!");
	    }

	    if (PlayerInfo[playerid][casa_atual] != INVALID_HOUSE_ID || IsPlayerInPublic(playerid) || GetPlayerInterior(playerid) != 0) {
     		return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode criar uma família aqui!");
	    }

		new idf = getPlayerFamily( playerid );

		if ( idf != -1 ) {
		    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você já pertence a uma família!");
		}

	    new id = createFamily(nomefamily, x, y, z, ang, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid), PlayerName[playerid]);

		if ( id != -1) {

		    format(string, sizeof string, "* Você criou a família %s, use /ajudafamilia para saber os comandos!", nomefamily);
		    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

		    format(string, sizeof string, "[Famílias] %s criou uma família chamada '%s', use /familias para mais informações!", PlayerName[playerid], nomefamily);
		    SendClientMessageToAll(0xFFAAAAFF, string);

		    SetPVarInt(playerid, "FamilyAutorizado", 0);

		    // LOGS
		    format(string, sizeof string, "%s criou a familia %s", PlayerName[playerid], nomefamily);
		    server_log("family", string);

		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* O limite de famílias criadas no servidor foi atingido!");
		}
	}
	else if (strfind(params, "Nome", true) != -1) {

        new nomefamily[MAX_FAMILY_NAME],
			idf = getPlayerFamily(playerid);
        
        if (!IsPlayerOwnerFamily(playerid, idf)) return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é o líder/sub da família.");

	    if (PlayerInfo[playerid][pCashVip] < 5000) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você precisa ter 5.000 cash para trocar nome da família.");

	    if(sscanf(params, "s[75]s[24]", null, nomefamily)) return SendClientMessage(playerid, 0xBBBBBBFF, "Modo de uso: /familia nome (novo nome da familia)");

	    if (strlen(nomefamily) >= MAX_FAMILY_NAME) return SendClientMessage(playerid, COLOR_LIGHTRED, "* O nome da família está muito grande!");

	    if (IsFamilyExist(nomefamily)) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Já existe uma família com o mesmo nome!");
		
		format(familyInfo[idf][familyName], MAX_FAMILY_NAME, nomefamily);
		
		PlayerInfo[playerid][pCashVip] -= 5000;
		
		format(string, sizeof string, "*(( %s mudou o nome da família para %s ))*", PlayerName[playerid], nomefamily);
	    sendFamilyMsg(idf, 0xFFAAAAFF, string), server_log("family", string);
	    
	    saveFamily(idf);
	}
	else if (strfind(params, "Info", true) != -1) {

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

		    showFamilyInfo( playerid, id );
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "Spawn", true) != -1) {

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

			    if (PlayerInfo[playerid][casa_atual] != INVALID_HOUSE_ID || IsPlayerInPublic(playerid) || GetPlayerInterior(playerid) != 0) {
			        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode colocar o spawn da sua família aqui!");
			    }

				setFamilySpawn(id, x, y, z, ang, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));

			    format(string, sizeof string, "* O novo spawn da família será aqui!");
			    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

			    format(string, sizeof string, "Spawn: %.4f | %.4f | %.4f | Interior: %d | World: %d", x, y, z, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
			    SendClientMessage(playerid, TEAM_GROVE_COLOR, string);

			    // LOGS
			    format(string, sizeof string, "[%s] %s setou o spawn da familia: %.4f | %.4f | %.4f", familyInfo[id][familyName], PlayerName[playerid], x, y, z);
			    server_log("family", string);

			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "Carro", true) != -1) {

		new id = getPlayerFamily( playerid );

	  	if (PlayerInfo[playerid][casa_atual] != INVALID_HOUSE_ID || IsPlayerInPublic(playerid) || GetPlayerInterior(playerid) != 0) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode usar este comando aqui!");
	    }

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

			    SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Escolha um carro para comprar para a família.");
			    SendClientMessage(playerid, COLOR_LIGHTBLUE, "OBS1: O veículo custa $5.000.000, o dinheiro gasto não será reembolsado!");
                SendClientMessage(playerid, COLOR_LIGHTBLUE, "OBS2: Ao ser comprado/trocado, o veículo irá sempre nascer na sua posição atual!");

                listFamilyCars( playerid, id );

			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "Convidar", true) != -1) {

	    if(sscanf(params, "s[75]u", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Convidar [playerid]");
	    }

	    if(!IsPlayerConnected(giveplayerid)) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* O jogador não está conectado!");
	    }

	    if (getPlayerFamily( giveplayerid ) != -1) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Este jogador já participa de uma família!");
	    }

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

			if (IsPlayerOwnerFamilyEx( playerid, id )) {

			    format(string, sizeof string, "* Você convidou %s para participar da sua família, aguarde uma resposta do mesmo!", PlayerName[giveplayerid]);
			    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

			    format(string, sizeof string, "* %s convidou você para participar da família %s, use /aceitarfamilia para aceitar!", PlayerName[playerid], familyInfo[id][familyName]);
			    SendClientMessage(giveplayerid, COLOR_LIGHTBLUE, string);

			    SetPVarInt(giveplayerid, "familyAcc", id);

			    // LOGS
			    format(string, sizeof string, "[%s] %s convidou %s", familyInfo[id][familyName], PlayerName[playerid], PlayerName[giveplayerid]);
			    server_log("family", string);
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "DarSub", true) != -1) {

	    if(sscanf(params, "s[75]u", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia DarSub [playerid]");
	    }

	    if(!IsPlayerConnected(giveplayerid)) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* O jogador não está conectado!");
	    }

	    if (getPlayerFamily( giveplayerid ) != getPlayerFamily( giveplayerid )) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Este jogador não participa da sua família!");
	    }

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

			    format(string, sizeof string, "* Você promoveu %s para sub-lider da família!", PlayerName[giveplayerid]);
			    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

			    format(string, sizeof string, "* %s promoveu você para sub-lider da família %s!", PlayerName[playerid], familyInfo[id][familyName]);
			    SendClientMessage(giveplayerid, COLOR_LIGHTBLUE, string);

			    format(familyInfo[id][familySubLeader], 24, PlayerName[giveplayerid]);

                saveFamily( id );

			    // LOGS
			    format(string, sizeof string, "[%s] %s deu sub para %s", familyInfo[id][familyName], PlayerName[playerid], PlayerName[giveplayerid]);
			    server_log("family", string);
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "Expulsar", true) != -1) {

	    if(sscanf(params, "s[75]u", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Expulsar [playerid]");
	    }

	    if(!IsPlayerConnected(giveplayerid)) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* O jogador não está conectado!");
	    }

		new id = getPlayerFamily( playerid );

	    if (getPlayerFamily( giveplayerid ) != id) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Este jogador é de uma família diferente da sua!");
	    }

	    if (giveplayerid == playerid) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode expulsar você mesmo, use /familia destruir!");
	    }

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

			    format(string, sizeof string, "* Você expulsou %s da sua família!", PlayerName[giveplayerid]);
			    SendClientMessage(playerid, COLOR_LIGHTRED, string);

			    format(string, sizeof string, "* %s expulsou você da família '%s'!", PlayerName[playerid], familyInfo[id][familyName]);
			    SendClientMessage(giveplayerid, COLOR_LIGHTRED, string);

				removeFamilyMember( id, PlayerName[giveplayerid] );

			    // LOGS
			    format(string, sizeof string, "[%s] %s expulsou %s", familyInfo[id][familyName], PlayerName[playerid], PlayerName[giveplayerid]);
			    server_log("family", string);
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	else if (strfind(params, "Limpar", true) != -1) {

	    if(sscanf(params, "s[75]d", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Limpar [Vaga ID]");
	    }

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

				giveplayerid --;

				if (!removeFamilyMemberId( id, giveplayerid )) {
				    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Houve um erro ao tentar limpar essa vaga, verifique se já está limpa ou se ela existe!");
				}

			    format(string, sizeof string, "* Você limpou a vaga nº %d, que era de %s.", giveplayerid, familyMembers[id][giveplayerid]);
			    SendClientMessage(playerid, COLOR_LIGHTRED, string);

			    // LOGS
			    format(string, sizeof string, "[%s] %s limpou a vaga %d", familyInfo[id][familyName], PlayerName[playerid], giveplayerid);
			    server_log("family", string);

				if (IsPlayerOnline( familyMembers[id][giveplayerid] )) {

			    	format(string, sizeof string, "* %s expulsou você da família '%s'!", PlayerName[playerid], familyInfo[id][familyName]);
			    	SendClientMessage(GetPlayerID(familyMembers[id][giveplayerid]), COLOR_LIGHTRED, string);
				}
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}

	else if (strfind(params, "depositar", true) != -1) {

	    if(sscanf(params, "s[75]d", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Depositar [Valor]");
	    }

	    if (giveplayerid < 20000 || giveplayerid > 5000000) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Valor mínimo 20.000 e máximo 5.000.000!");
	    }

	    if (GetPlayerMoney(playerid) < giveplayerid) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não tem esse dinheiro todo!");
	    }

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

		  	format(string, sizeof string, "* Você depositou $%s no cofre da família.", FormatGrana(giveplayerid));
	    	SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

			GivePlayerMoney(playerid, -giveplayerid);
			familyInfo[id][familyMoney] += giveplayerid;

			saveFamily( id );

		    // LOGS
		    format(string, sizeof string, "[%s] %s depositou $%d", familyInfo[id][familyName], PlayerName[playerid], giveplayerid);
		    server_log("family", string);

		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}

	else if (strfind(params, "sacar", true) != -1) {

	    if(sscanf(params, "s[75]d", null, giveplayerid)) {
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /familia Sacar [Valor]");
	    }

        new id = getPlayerFamily( playerid );

	    if (familyInfo[id][familyMoney] < giveplayerid) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* A família não tem esse dinheiro todo!");
	    }

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

				format(string, sizeof string, "* Você sacou $%s do cofre da família!", FormatGrana(giveplayerid));
                SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

				GivePlayerMoney(playerid, giveplayerid);
				familyInfo[id][familyMoney] -= giveplayerid;

				saveFamily( id );

			    // LOGS
			    format(string, sizeof string, "[%s] %s sacou $%d", familyInfo[id][familyName], PlayerName[playerid], giveplayerid);
			    server_log("family", string);
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}
	}
	
	else if (strfind(params, "Renovar", true) != -1) {

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

		    if (IsPlayerOwnerFamilyEx( playerid, id )) {

			    MEGAString[0] = EOS;

			    strcat(MEGAString, "\n{FFF000}>>			{FFFFFF}Renovação de família (+30 dias)			{FFF000}<<\n\n");

			    strcat(MEGAString, "{FFFFFF}* Caso queira renovar família com 15 trocas de nick use: {00FFFF}''{00FF00}TROCAS{00FFFF}'' (40.000 de cash)\n");

				strcat(MEGAString, "{FFFFFF}* Caso queira renovar a família sem as trocas de nick use: {00FFFF}''{00FF00}SEM-TROCAS{00FFFF}'' (20.000 de cash)\n\n");

				strcat(MEGAString, "{FF6347}OBS: {B4B5B7}Não fazemos devolução caso confirme a compra!\n");

				ShowPlayerDialog(playerid, 7765, DIALOG_STYLE_INPUT, "{FFFFFF} » {00FFFF}CASH » {FFFFFF}Transferir Cash !", MEGAString, "Continuar", "");

			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder ou sub-líder família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
		}

		saveFamily( id );
	}

	else if (strfind(params, "Destruir", true) != -1) {

		new id = getPlayerFamily( playerid );

		if ( id != -1 ) {

			if (IsPlayerOwnerFamily( playerid, id )) {

				format(string, sizeof string, "* Você destruiu a família '%s', todas as informações da mesma foram deletadas!", familyInfo[id][familyName]);
                SendClientMessage(playerid, COLOR_LIGHTRED, string);

        		destroyFamily( id );

			    // LOGS
			    format(string, sizeof string, "[%s] %s destruiu a familia", familyInfo[id][familyName], PlayerName[playerid]);
			    server_log("family", string);
			} else {
			    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o líder da família pode usar este comando!");
			}
		} else {
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a uma família!");
		}

	} else {
	    showFamilyCommands(playerid);
	}

	return 1;
}

CMD:irfamilia(playerid, params[]) {

	if (PlayerInfo[playerid][pAdmin] < 1) {
		return SendClientMessage(playerid, COLOR_WHITE, "* Você não está autorizado a usar este comando!");
	}

	new idfam;

	if (sscanf(params, "d", idfam)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /irfamilia [id]");
	}

	if (idfam < 0 || idfam >= MAX_FAMILYS) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	if (!Iter_Contains(IterFamily, idfam)) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	SetPlayerPos(playerid, familyInfo[idfam][familySpawn][0], familyInfo[idfam][familySpawn][1], familyInfo[idfam][familySpawn][2]);
	SetPlayerInterior(playerid, familyInfo[idfam][familyInterior]);
	SetPlayerVirtualWorld(playerid, familyInfo[idfam][familyWorld]);
	SendClientMessage(playerid, COLOR_LIGHTGREEN, " Você foi teleportado até a família!");

	return 1;
}

CMD:autorizarf(playerid, params[]) {

	if (PlayerInfo[playerid][pAdmin] < 1337) {
		return SendClientMessage(playerid, COLOR_WHITE, "* Você não está autorizado a usar este comando!");
	}

	if (sscanf(params, "u", giveplayerid)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /autorizarf [playerid]");
	}

	if (!IsPlayerConnected(giveplayerid)) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* O jogador não está conectado!");
	}

	new string[128];
	format(string, sizeof string, "* Você autorizou %s a criar uma família!", PlayerName[giveplayerid]);
	SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
	format(string, sizeof string, "* O admin %s autorizou você a criar uma família, use '/familia criar' para mais informações!", PlayerName[playerid]);
	SendClientMessage(giveplayerid, COLOR_LIGHTBLUE, string);

	SetPVarInt(giveplayerid, "FamilyAutorizado", 1);

    format(string, sizeof string, "Admin %s autorizou %s a criar uma família", PlayerName[playerid], PlayerName[giveplayerid]);
    server_log("family", string);

	return 1;
}

CMD:destruirfamilia(playerid, params[]) {

	if (PlayerInfo[playerid][pAdmin] < 1337) {
		return SendClientMessage(playerid, COLOR_WHITE, "* Você não está autorizado a usar este comando!");
	}

	new idfam;

	if (sscanf(params, "d", idfam)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /destruirfamila [id]");
	}

	if (idfam < 0 || idfam >= MAX_FAMILYS) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	if (!Iter_Contains(IterFamily, idfam)) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	new string[128];

	format(string, sizeof string, "[Famílias] O administrador %s destruiu a família '%s'", PlayerName[playerid], familyInfo[idfam][familyName]);
	SendClientMessageToAll(0xFFAAAAFF, string);

	destroyFamily( idfam );

    format(string, sizeof string, "Admin %s destruiu a familia %s", PlayerName[playerid], familyInfo[idfam][familyName]);
    server_log("family", string);

	return 1;
}

CMD:vencimentofamilia(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3002) {
		return SendClientMessage(playerid, COLOR_WHITE, "* Você não está autorizado a usar este comando!");
	}

	new idfam, quantidade;

	if (sscanf(params, "dd", idfam, quantidade)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /vencimentofamilia [id] [dias]");
	}

	if (idfam < 0 || idfam >= MAX_FAMILYS) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	if (!Iter_Contains(IterFamily, idfam)) {
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "* Família Inválida!");
	}

	new string[128];

	format(string, sizeof string, "[Famílias] O administrador %s setou vencimento da família '%s' para %d dias.", PlayerName[playerid], familyInfo[idfam][familyName], quantidade);
	SendClientMessageToAll(0xFFAAAAFF, string);

	familyInfo[idfam][familyVencimento] = getdate() + quantidade;
	
	saveFamily( idfam );

    Log::("family", "[Adminstração]: %s setou vencimento da familia %s para %d dias.", PlayerName[playerid], familyInfo[idfam][familyName], quantidade);

	return 1;
}

CMD:donofamilia(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3002) return SendClientMessage(playerid, COLOR_WHITE, "Você não tem autorização para usar esse comando.");

	new idfam, namePlayer[MAX_PLAYER_NAME];
	if (sscanf(params, "ds[24]", idfam, namePlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /donofamilia (id da família) (nome do jogador)");

	if (idfam < 0 || idfam >= MAX_FAMILYS) return SendClientMessage(playerid, -1, "O id da família digitado é inválido ou não existe.");

	if (!Iter_Contains(IterFamily, idfam)) return SendClientMessage(playerid, -1, "O id da família digitado não existe no servidor.");

	new string[128];

	format(string, sizeof string, "[FAMÍLIAS] %s, %s setou dono da família '%s' para %s.", GetAdminCargo(playerid), PlayerName[playerid], familyInfo[idfam][familyName], namePlayer);
	SendClientMessageToAll(0xFFAAAAFF, string);

	format(familyInfo[idfam][familyLeader], MAX_PLAYER_NAME, namePlayer);
	saveFamily(idfam);

    Log::("family", "[Adminstração]: %s setou dono da familia %s para %s.", PlayerName[playerid], familyInfo[idfam][familyName], namePlayer);

	return true;
}

CMD:aceitarfamilia(playerid) {

	new id = GetPVarInt(playerid, "familyAcc");

	if ( id != -1 ) {

	    SetPVarInt(playerid, "familyAcc", -1);

	    new string[144];

	    if (!addFamilyMember( id, PlayerName[playerid] )) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Não há mais vagas nesta família!");
	    }

	    format(string, sizeof string, "* Parabéns, você acaba de entrar para a família '%s', use /ajudafamilia para saber os comandos!", familyInfo[id][familyName]);
	    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

	    format(string, sizeof string, " %s @ %s acaba de entrar para a família. Dê as boas-vidas a ele!", familyInfo[id][familyName], PlayerName[playerid]);
	    sendFamilyMsg( id , 0xFFAAAAFF, string);

 	    format(string, sizeof string, "%s entrou pra familia %s", PlayerName[playerid], familyInfo[id][familyName]);
	    server_log("family", string);

	} else {
	    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não foi convidado para nenhuma família!");
	}
	return 1;
}

CMD:sairfamilia(playerid) {

	new id = getPlayerFamily( playerid );

	if ( id != -1 ) {

		if (IsPlayerOwnerFamily( playerid, id )) {
			return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode sair da família pois é o líder, use /familia destruir!");
		}

	    new string[144];

	    format(string, sizeof string, "* Você acaba de sair da família '%s'", familyInfo[id][familyName]);
	    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

	    format(string, sizeof string, " %s @ %s saiu da família!", familyInfo[id][familyName], PlayerName[playerid]);
	    sendFamilyMsg( id , 0xFFAAAAFF, string);

	    removeFamilyMember( id, PlayerName[playerid] );

	    format(string, sizeof string, "%s saiu da familia %s", PlayerName[playerid], familyInfo[id][familyName]);
	    server_log("family", string);

	} else {
	    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pertence a nenhuma família!");
	}
	return 1;
}
