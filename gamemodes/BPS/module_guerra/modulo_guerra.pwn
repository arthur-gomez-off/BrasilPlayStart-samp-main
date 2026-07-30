/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2012 - 2016
                             Módulo: Novo sistema de guerra
						 ==========================

\**--------------------------------------------------------------------------**/

#define WAR_AREA_SIZE     		  300.0
#define WAR_KILL_POINTS   		  1500
#define WAR_DEATH_POINTS  		  1000
#define WAR_AIRDROP_POINTS  	  10000
#define WAR_VEHICLE_DEATH_POINTS  500
#define WAR_DISCONNECT_POINTS  	  400

/*
Pontos por kill: +1500
Pontos perdidos ao morrer dentro da guerra: -1000
Pontos perdidos por veiculo de guerra destruido na guerra: -500
Pontos perdidos ao desconectar dentro da guerra: -400
Pontos ganhos ao pegar o AirDrop: +10000
A cada segundo a org ganha +5 pontos por cada membro dentro da guerra
*/

new
	bool:orgWarTerror,
	bool:orgAtentadoTerror,
	orgWarCreated[MAX_ORGS],
	orgAtentadoCreated[MAX_ORGS]
;

enum guerra_ENUM {

	warCreated,
	warTime,
	warTimer,
	warTimeAirdrop,
	Float: warPosX,
	Float: warPosY,
	warGrana,
	warColor,
	warGz,
	warArea,
}
stock warInfo[guerra_ENUM];

// Orgs q participam da guerra
stock const warValidOrgs[] = {3, 15, 20, 23};

// Org pontos
stock warOrgPoints[MAX_ORGS] = {0, ...};

// Org kills
stock warOrgKills[MAX_ORGS] = {0, ...};

// Org deaths
stock warOrgDeaths[MAX_ORGS] = {0, ...};

// Org deaths vehicles
stock warOrgVDeaths[MAX_ORGS] = {0, ...};

// Textdraws
stock Text:textWar[14];

// Armas airdrop
stock warAirdrop[2] = {-1, ...};

enum atentado_ENUM
{
	atentadoCreated,
	atentadoTime,
	atentadoTimer,
	Float: atentadoPosX,
	Float: atentadoPosY,
	atentadoGrana,
	atentadoColor,
	atentadoOrg,
	atentadoGz,
	atentadoArea,
}
stock atentadoInfo[atentado_ENUM];

//Text Atentado
stock Text:textAtentado;

// Stocks
stock warCreate(playerid, Float:x, Float:y, Float:z, time)
{
	#pragma unused z
	
	if (warInfo[warCreated]) return false;
	
	// Reset things
	warInfo[warCreated] = 1;
	warInfo[warTime] = time;
	warInfo[warTimeAirdrop] = 15 * 60;
	warInfo[warGrana] = 500;
	warInfo[warColor] = GetPlayerColor(playerid) + 0x10;
	warInfo[warPosX] = x;
	warInfo[warPosY] = y;
	
	orgWarTerror = true;
	
	// Reset orgs points
	for(new index; index < sizeof warOrgPoints; index++)
	{
	    warOrgPoints[index] = 0;
	    warOrgKills[index] = 0;
	    warOrgDeaths[index] = 0;
	    warOrgVDeaths[index] = 0;
	}
	
	new string[128];
	
	// Mensagens
	SendClientMessageToAll(GetPlayerColor(playerid), "|__________________________________________________________________________________________________________|");
	format(string, sizeof string, "| GUERRA | %s e os %s iniciaram uma guerra, não se aproxime da área marcada no mapa", PlayerName[playerid], GetOrgName(GetPlayerOrg(playerid)));
    SendClientMessageToAll(GetPlayerColor(playerid), string);
	format(string, sizeof string, "| GUERRA | A duração da guerra vai ser de %s", ConvertTime(time));
    SendClientMessageToAll(GetPlayerColor(playerid), string);
	SendClientMessageToAll(GetPlayerColor(playerid), "|__________________________________________________________________________________________________________|");
	
	// Create areas
	warInfo[warGz] = GangZoneCreate(x-WAR_AREA_SIZE, y-WAR_AREA_SIZE, x+WAR_AREA_SIZE, y+WAR_AREA_SIZE);
	warInfo[warArea] = CreateDynamicRectangle(x-WAR_AREA_SIZE, y-WAR_AREA_SIZE, x+WAR_AREA_SIZE, y+WAR_AREA_SIZE);
	
	GangZoneShowForAll(warInfo[warGz], warInfo[warColor]);
	GangZoneFlashForAll(warInfo[warGz], warInfo[warColor] - 0x30);
	
	DestroyDynamicObject(warAirdrop[0]);
	DestroyDynamicPickup(warAirdrop[1]);
	
	warAirdrop[0] = -1;
	warAirdrop[1] = -1;
	
	// Set timer
	warInfo[warTimer] = SetTimer("warServerUpdate", 1000, true);
	
	return 1;
}

stock atentadoCreate(playerid, Float:x, Float:y, Float:z, time)
{
	#pragma unused z

	if (atentadoInfo[atentadoCreated]) return false;

	// Reset things
	atentadoInfo[atentadoCreated] = 1;
	atentadoInfo[atentadoOrg] = GetPlayerOrg(playerid);
	atentadoInfo[atentadoTime] = time;
	atentadoInfo[atentadoColor] = GetPlayerColor(playerid) + 0x90;
	atentadoInfo[atentadoPosX] = x;
	atentadoInfo[atentadoPosY] = y;

	new string[128];

	// Mensagens
	SendClientMessageToAll(GetPlayerColor(playerid), "-");
	format(string, sizeof string, "| ATENTADO | %s e os %s iniciaram um atentado, não se aproxime da área marcada no mapa", PlayerName[playerid], GetOrgName(GetPlayerOrg(playerid)));
    SendClientMessageToAll(GetPlayerColor(playerid), string);
    format(string, sizeof string, "| ATENTADO | Para finalizar o atentado o valor é de: {00AA00}$%s {FFFFFF}, caso queira pagar: /pagaratentado.", FormatGrana(atentadoInfo[atentadoGrana]));
    SendClientMessageToAll(-1, string);
	SendClientMessageToAll(GetPlayerColor(playerid), "-");

	// Create areas
	atentadoInfo[atentadoGz] = GangZoneCreate(x-200, y-200, x+200, y+200);
	atentadoInfo[atentadoArea] = CreateDynamicRectangle(x-200, y-200, x+200, y+200);

	GangZoneShowForAll(atentadoInfo[atentadoGz], atentadoInfo[atentadoGz]);

	// Set timer
	atentadoInfo[atentadoTimer] = SetTimer("atentadoServerUpdate", 1000, true);

	return 1;
}

CMD:pagaratentado(playerid, params[])
{
    if (PlayerInfo[playerid][pLevel] < 5) return SendClientMessage(playerid, -1, "Você precisa ser nível 5+ para pagar o atentado.");

 	if (PlayerInfo[playerid][pJailed] > 0) return SendClientMessage(playerid, -1, "Você não pode usar este comando preso.");

	if (sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, -1, "Modo de uso: /pagaratentado (seu id) para confirmar");
	
	if (giveplayerid != playerid) return SendClientMessage(playerid, -1, "Você precisa colocar o seu id para confirmar o pagamento.");
	
	if (GetPlayerMoney(playerid) < atentadoInfo[atentadoGrana]) return SendClientMessage(playerid, -1, "Você não tem esse valor em mãos.");
	
	if (atentadoInfo[atentadoTime] > (15 * 60)) return SendClientMessage(playerid, -1, "O atentado apenas pode ser pago após 5 minutos de ter iniciado.");
	
	if (atentadoInfo[atentadoTime] < 1) return SendClientMessage(playerid, -1, "Não está tendo um atentado no momento.");
	
	GivePlayerMoney(playerid, -atentadoInfo[atentadoGrana]);
	addOrgMoney(atentadoInfo[atentadoOrg], atentadoInfo[atentadoGrana]);

    new string[144];

	format(string, sizeof(string), "O jogador %s pagou o fim do atentado para a organização: %s.", PlayerName[playerid], GetNomeOrg(atentadoInfo[atentadoOrg]));
	SendClientMessageToAll(COLOR_LIGHTRED, string), server_log("pagaratentado", string);

	atentadoDestroy();

	return true;
}

stock warDestroy() {

	// Kill timer
	KillTimer(warInfo[warTimer]);
	
	// Destroy areas
	DestroyDynamicArea(warInfo[warArea]);
	GangZoneDestroy(warInfo[warGz]);
	
	// Esconder textdraws para todos
	for(new index; index < sizeof textWar; index++) {
	    TextDrawHideForAll(textWar[index]);
	}
	
	warInfo[warCreated] = 0;
	
	DestroyDynamicObject(warAirdrop[0]);
	DestroyDynamicPickup(warAirdrop[1]);

	warAirdrop[0] = -1;
	warAirdrop[1] = -1;
	
	// Pegar o vencedor
	new
	    orgWinner = warGetWinner();
	    
	if (orgWinner != -1) {
	
	    new string[144];
	
		SendClientMessageToAll(-1, "|__________________________________________________________________________________________________________|");
		format(string, sizeof string, "| GUERRA | A guerra chega ao fim tendo como vencedora a organização: {00FFFF}%s {FFFFFF}com {FFAA00}%d {FFFFFF}pontos.", GetOrgName(orgWinner), warOrgPoints[orgWinner]);
	    SendClientMessageToAll(-1, string);
        format(string, sizeof string, "| GUERRA | Prêmio: {00AA00}$%s {FFFFFF}e cada membro ganhou: {00FFFF}Caixa Surpresa Gigante", FormatGrana(warInfo[warGrana]));
        SendClientMessageToAll(-1, string);
		SendClientMessageToAll(-1, "|__________________________________________________________________________________________________________|");

		// Dar premios
	 	addOrgMoney(orgWinner, warInfo[warGrana]);
	 	
		foreach(new i : Player)
		{
			if(GetPlayerOrg(i) == orgWinner){
		        givePlayerCaixa(i, ITEM_TYPE_CAIXAGIGANTE);
		    }
		}
		
		// Mostrar resultado pra todos
		for(new index; index < sizeof textWar; index++) {
		    TextDrawShowForAll(textWar[index]);
		}
		SetTimer("hideWarTextdraws", 7000, false);
	} else {
		SendClientMessageToAll(-1, "|__________________________________________________________________________________________________________|");
        SendClientMessageToAll(-1, "| GUERRA | A guerra terminou sem nenhuma org vencedora");
		SendClientMessageToAll(-1, "|__________________________________________________________________________________________________________|");

	}
}

stock atentadoDestroy() {

	// Kill timer
	KillTimer(atentadoInfo[atentadoTimer]);

	// Destroy areas
	DestroyDynamicArea(atentadoInfo[atentadoArea]);
	GangZoneDestroy(atentadoInfo[atentadoGz]);

	atentadoInfo[atentadoCreated] = 0;

	SendClientMessageToAll(-1, "-");
	SendClientMessageToAll(-1, "| ATENTADO | FINALIZADO, motivo: Acabou o tempo ou alguém pagou!");
	SendClientMessageToAll(-1, "-");
}

serverCallback: hideWarTextdraws() {
	for(new index; index < sizeof textWar; index++) {
	    TextDrawHideForAll(textWar[index]);
	}
}

stock warShowPlayerTextdraws(playerid) {
	for(new index; index < sizeof textWar; index++) {
	    TextDrawShowForPlayer(playerid, textWar[index]);
	}
}

stock warHidePlayerTextdraws(playerid) {
	for(new index; index < sizeof textWar; index++) {
	    TextDrawHideForPlayer(playerid, textWar[index]);
	}
}

stock warIsOrgParticipe(orgid) {

	for(new index; index < sizeof warValidOrgs; index++) {
	    if (warValidOrgs[index] == orgid) return 1;
	}
	return 0;
}

stock warIsCreated() return warInfo[warCreated];

stock warIsPlayerIn(playerid) {

	if (!warInfo[warCreated])
	    return 0;

	static
	    Float:x, Float:y, Float:z;
	    
	GetPlayerPos(playerid, x, y, z);

	return IsPointInDynamicArea(warInfo[warArea], x, y, z);
}

stock atentadoIsCreated() return atentadoInfo[atentadoCreated];

stock atentadoIsPlayerIn(playerid) {

	if (!atentadoInfo[atentadoCreated])
	    return 0;

	static
	    Float:x, Float:y, Float:z;

	GetPlayerPos(playerid, x, y, z);

	return IsPointInDynamicArea(atentadoInfo[atentadoArea], x, y, z);
}

stock warGetWinner() {

	new winnerpoints = 1, winner = -1;
	
	for(new index; index < sizeof warOrgPoints; index++) {

		if (warOrgPoints[index] > winnerpoints) {
		    winnerpoints = warOrgPoints[index];
		    winner = index;
		}
	}
	return winner;
}

stock warGetTotalPoints() {
	return (warOrgPoints[3] + warOrgPoints[15] + warOrgPoints[20] + warOrgPoints[23] + warOrgPoints[29]);
}

stock warSendMessage(message[], color = 0xFFFFFFFF) {

    foreach(new playerid : Player) {
		if (warIsOrgParticipe(GetPlayerOrg(playerid))) {
			SendClientMessage(playerid, color, message);
		}
    }
}

stock warCheckDeath(playerid) {

	if (!warInfo[warCreated])
	    return 0;

   	if (!warIsPlayerIn(playerid))
	    return 0;

	static
	    playerOrg;

	// Get a players org
	playerOrg = GetPlayerOrg(playerid);

	if (!warIsOrgParticipe(playerOrg))
	    return 0;

	// Give org points
	warOrgDeaths[playerOrg] ++;
    warOrgPoints[playerOrg] -= WAR_DEATH_POINTS;

	if (warOrgPoints[playerOrg] < 0) {
	    warOrgPoints[playerOrg] = 0;
	}
	
	return 1;
}

stock warCheckKill(playerid, killerid) {

	if (killerid == INVALID_PLAYER_ID)
	    return 0;

	if (!warInfo[warCreated])
	    return 0;

	static
	    playerOrg,
	    killerOrg;
	    
	// Get a players org
	playerOrg = GetPlayerOrg(playerid);
	killerOrg = GetPlayerOrg(killerid);
	    
	if (playerOrg == killerOrg)
	    return 0;
	    
	if (!warIsPlayerIn(killerid))
	    return 0;
	    
	if (!warIsOrgParticipe(playerOrg) or !warIsOrgParticipe(killerOrg))
	    return 0;
	    
    warInfo[warGrana] += 5000 + random(2000);
	    
	// Give org points
	warOrgKills[killerOrg] ++;
	warOrgDeaths[playerOrg] ++;
	    
    warOrgPoints[killerOrg] += WAR_KILL_POINTS;
    warOrgPoints[playerOrg] -= WAR_DEATH_POINTS;
	    
	if (warOrgPoints[playerOrg] < 0) {
	    warOrgPoints[playerOrg] = 0;
	}
	    
	return 1;
}

serverCallback: warServerUpdate() {

	if (!warInfo[warCreated])
	    return 0;

    warInfo[warTime] --;

    if (warInfo[warTime] > 0) {

        new string[144];

        format(string, sizeof string, "tempo restante: %s~n~total pontos: %d", ConvertTime(warInfo[warTime]), warGetTotalPoints());
        TextDrawSetString(textWar[2], string);

        // Update K/D das orgs
        format(string, sizeof string, "K: %d  D: %d  VD: %d~n~~n~~n~K: %d  D: %d  VD: %d~n~~n~~n~K: %d  D: %d  VD: %d~n~~n~~n~K: %d  D: %d  VD: %d",
		warOrgKills[3], warOrgDeaths[3], warOrgVDeaths[3],
		warOrgKills[15], warOrgDeaths[15], warOrgVDeaths[15],
		warOrgKills[20], warOrgDeaths[20], warOrgVDeaths[20],
		warOrgKills[23], warOrgDeaths[23], warOrgVDeaths[23]);
        TextDrawSetString(textWar[12], string);

        // Update points
        format(string, sizeof string, "%d~n~~n~~n~%d~n~~n~~n~%d~n~~n~~n~%d~n~",
		warOrgPoints[3], warOrgPoints[15], warOrgPoints[20], warOrgPoints[23]);
        TextDrawSetString(textWar[13], string);

        // Update progressbar
        static
            Float:totalpoints,
            Float:orgpoints;

		totalpoints = warGetTotalPoints();

		// Não bugar a barra
		if (totalpoints < 1.0) {
		    totalpoints = 1.0000;
		}

		// Exercito
		orgpoints = warOrgPoints[3];
        TextDrawTextSize(textWar[8], ((23.0 - 6.0) + (((76.0 + 6.0) - 23.0) * orgpoints) / totalpoints), 0.000000);

		// As Farc
		orgpoints = warOrgPoints[15];
        TextDrawTextSize(textWar[9], ((23.0 - 6.0) + (((76.0 + 6.0) - 23.0) * orgpoints) / totalpoints), 0.000000);

		// Estado Islamico
		orgpoints = warOrgPoints[20];
        TextDrawTextSize(textWar[10], ((23.0 - 6.0) + (((76.0 + 6.0) - 23.0) * orgpoints) / totalpoints), 0.000000);

		// Guerrilheiros Israelitas
		orgpoints = warOrgPoints[23];
        TextDrawTextSize(textWar[11], ((23.0 - 6.0) + (((76.0 + 6.0) - 23.0) * orgpoints) / totalpoints), 0.000000);

        // Mostrar textdraws para membros da guerra
        foreach(new playerid : Player) {

			static
			    playerOrg;

			playerOrg = GetPlayerOrg(playerid);

			if (warIsOrgParticipe(playerOrg)) {

				// Mostrar textdraws guerra
				warShowPlayerTextdraws(playerid);

				// Se tiver na guerra, dar pontos
				if (warIsPlayerIn(playerid)) {
				    warOrgPoints[playerOrg] += 2;
				}
			} else {
				// Esconder textdraws guerra
				warHidePlayerTextdraws(playerid);
			}
        }

        // Airdrop

        warInfo[warTimeAirdrop] --;

        if (warInfo[warTimeAirdrop] < 1) {

			DestroyDynamicObject(warAirdrop[0]);
			DestroyDynamicPickup(warAirdrop[1]);

			warAirdrop[0] = -1;
			warAirdrop[1] = -1;

            warInfo[warTimeAirdrop] = 15 * 60;

            // Criar drop
            static
                Float:x, Float:y, Float:z;

			x = (warInfo[warPosX] + (randomfloat(WAR_AREA_SIZE) - randomfloat(WAR_AREA_SIZE)));
			y = (warInfo[warPosY] + (randomfloat(WAR_AREA_SIZE) - randomfloat(WAR_AREA_SIZE)));

			MapAndreas_FindZ_For2DCoord(x, y, z);

			warAirdrop[0] = CreateDynamicObject(2903, x, y, z + 300.0, 0.0, 0.0, 0.0, -1, -1, -1, 800.0, 800.0);
			MoveDynamicObject(warAirdrop[0], x, y, z + 7.0, 1.9, 0.0, 0.0, 0.0);

			warSendMessage("| {FF0000}AIRDROP{FFFFFF} | Um airdrop foi lançado na zona de guerra, em breve chegará ao solo.");
        }
    } else {
        warDestroy();
    }
    return 1;
}

serverCallback: atentadoServerUpdate()
{
	if (!atentadoInfo[atentadoCreated]) return false;

    atentadoInfo[atentadoTime] --;

    if (atentadoInfo[atentadoTime] > 0) {

        new string[144];

        format(string, sizeof string, "atentado nesse local~n~tempo atentado: %s", ConvertTime(warInfo[warTime]));
        TextDrawSetString(textAtentado, string);
        
        foreach(new playerid : Player) {

			if (atentadoIsPlayerIn(playerid)) {

				// Mostrar textdraws guerra
    			TextDrawShowForPlayer(playerid, textAtentado);

			} else {
				// Esconder textdraws guerra
				TextDrawHideForPlayer(playerid, textAtentado);
			}
        }
    } else {
        atentadoDestroy();
    }
    return 1;
}

public OnDynamicObjectMoved(objectid) {

	if (warAirdrop[0] == objectid) {
	
	    if (warInfo[warCreated]) {
	    
	        static
	            Float:x, Float:y, Float:z;

			GetDynamicObjectPos(objectid, x, y, z);
	            
            MapAndreas_FindZ_For2DCoord(x, y, z);
            
            z = z + 1.0;
            
            warAirdrop[1] = CreateDynamicPickup(1271, 24, x, y, z);
            
			warSendMessage("| {FF0000}AIRDROP{FFFFFF} | O airdrop chegou ao solo, nele contém pontos e armas poderosas.");
	    }
	
	    warAirdrop[0] = -1;
	
	    DestroyDynamicObject(objectid);
	    
	}

	#if defined warOnDynamicObjectMoved
	    warOnDynamicObjectMoved(objectid);
	#endif
	return 1;
}
#if defined _ALS_OnDynamicObjectMoved
	#undef OnDynamicObjectMoved
#else
	#define _ALS_OnDynamicObjectMoved
#endif
#define OnDynamicObjectMoved warOnDynamicObjectMoved
#if defined warOnDynamicObjectMoved
    forward warOnDynamicObjectMoved(objectid);
#endif

stock waOnPlayerPickUpDynamicPickup(playerid, pickupid) {

	if (warAirdrop[1] == pickupid) {

		new
		    playerOrg = GetPlayerOrg(playerid);

		if (warInfo[warCreated] and warIsOrgParticipe(playerOrg)) {
		
		    new string[128];
		    
		    format(string, sizeof string, "| {FF0000}AIRDROP{%06x} | %s pegou o airdrop, o mesmo ganhou armas e %d pontos para a organização.", GetPlayerColor(playerid) >>> 8, PlayerName[playerid], WAR_AIRDROP_POINTS);
		    warSendMessage(string, GetPlayerColor(playerid));
		
		    warOrgPoints[playerOrg] += WAR_AIRDROP_POINTS;
		
		    // Dar armas
		    SetPVarInt(playerid, "liberarMinigun", 1);
		    RemovePlayerWeapon(playerid, 38);
		    GivePlayerWeapon(playerid, 38, 800);
		
		    // Destruir coisas
		
			DestroyDynamicPickup(pickupid);

			warAirdrop[1] = -1;
		}
	}
	return 1;
}

CMD:guerra(playerid, params[])
{
	if(PlayerInfo[playerid][pJailed] != 0) return SendClientMessage(playerid,-1, "Você não pode criar guerra na cadeia!");

    if (atentadoInfo[atentadoCreated] || warInfo[warCreated]) return SendClientMessage(playerid, -1, "Está ocorrendo um atentado ou uma guerra no momento.");
    
    if (orgWarCreated[GetPlayerOrg(playerid)] > 0) return SendClientMessage(playerid, -1, "Sua organização precisa aguardar 2 paydays para criar outra guerra.");

	if (orgWarTerror == true) return SendClientMessage(playerid, -1, "Uma guerra foi finalizada nesse payday, aguarde o próximo.");

	static Float:x, Float:y, Float:z, time;
	    
	if (sscanf(params, "d", time)) return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /guerra [minutos (30 - 40)]");
	    
    if (time < 30 || time > 40) return SendClientMessage(playerid, -1, "Minutos de 30 - 40");

	if (!warIsOrgParticipe(GetPlayerOrg(playerid))) return SendClientMessage(playerid, -1, "Você não pode criar uma guerra!");
	    
	GetPlayerPos(playerid, x, y, z);
	
	warCreate(playerid, x, y, z, (time * 60));
	
	orgWarCreated[GetPlayerOrg(playerid)] = 2;

	return true;
}

CMD:atentado(playerid, params[])
{
	if (PlayerInfo[playerid][pJailed] != 0) return SendClientMessage(playerid,-1, "Você não pode criar um atentado na cadeia!");

    if (atentadoInfo[atentadoCreated] || warInfo[warCreated]) return SendClientMessage(playerid, -1, "Está ocorrendo um atentado ou uma guerra no momento.");
    
    if (orgAtentadoCreated[GetPlayerOrg(playerid)] > 0) return SendClientMessage(playerid, -1, "Sua organização precisa aguardar 2 paydays para criar outro atentado.");

	if (orgAtentadoTerror == true) return SendClientMessage(playerid, -1, "Um atentado foi finalizado nesse payday, aguarde o próximo.");
	
	if (PlayerInfo[playerid][pCargo] < 4) return SendClientMessage(playerid, -1, "Você precisa ser cargo 4 ou superior para usar esse comando.");

	static Float:x, Float:y, Float:z, time;

	new valorAtentado;
	if (sscanf(params, "dd", time, valorAtentado)) return SendClientMessage(playerid, -1, "Modo de uso: /atentado (tempo | 10 á 20 minutos) (valor)");

    if (time < 10 || time > 20) return SendClientMessage(playerid, -1, "O atentado deve durar entre 10 á 20 minutos.");
    
	if (countMembrosOn(playerid) < 3) return SendClientMessage(playerid, -1, "É necessário ter 3+ membros online da sua organização.");
    
    if (valorAtentado < 1000000 || valorAtentado > 20000000) return SendClientMessage(playerid, -1, "O valor deve ser entre $10.000.000 á $20.000.000.");

	if (!PlayerIsTerror(playerid)) return SendClientMessage(playerid, -1, "Você não pode criar um atentado!");
	
	GetPlayerPos(playerid, x, y, z);
	
	atentadoInfo[atentadoGrana] = valorAtentado;

	atentadoCreate(playerid, x, y, z, (time * 60));
	
	return 1;
}

CMD:airdroptheuszp(playerid, params[]) {
    warInfo[warTimeAirdrop] = 1;
	return 1;
}

CMD:terminarguerra(playerid, result[])
{
	if(PlayerInfo[playerid][pAdmin] < 1) {
	    return SendClientMessage(playerid, -1, "Você não é um Admin!");
	}

	if(isnull(result)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /terminarguerra [motivo]");
	}

    new string[144];

	format(string, sizeof(string), "AdmCmd: O admin %s terminou a guerra, motivo: %s", PlayerName[playerid], result);
	SendClientMessageToAll(COLOR_LIGHTRED, string);
		
	// Reset orgs points
	for(new index; index < sizeof warOrgPoints; index++) {
	    warOrgPoints[index] = 0;
	    warOrgKills[index] = 0;
	    warOrgDeaths[index] = 0;
	    warOrgVDeaths[index] = 0;
	}
		
	warDestroy();
		
	return 1;
}

CMD:terminaratentado(playerid, result[])
{
	if(PlayerInfo[playerid][pAdmin] < 1) {
	    return SendClientMessage(playerid, -1, "Você não é um Admin!");
	}

	if(isnull(result)) {
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /terminaratentado [motivo]");
	}

    new string[144];

	format(string, sizeof(string), "AdmCmd: O admin %s terminou o atentado, motivo: %s", PlayerName[playerid], result);
	SendClientMessageToAll(COLOR_LIGHTRED, string);

	atentadoDestroy();

	return 1;
}

CMD:warsetpointtheuszp(playerid, params[]) {

	static
	    orgid, points;

	if (sscanf(params, "dd", orgid, points)) return 1;

	warOrgPoints[orgid] = points;

	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	static
	    Float:x, Float:y, Float:z;
	    
	GetVehiclePos(vehicleid, x, y, z);

	switch (GetVehicleModel(vehicleid))
	{
	    case 520, 476, 432, 417, 425, 548, 563:
		{
	        new playerid = gLastDriver[vehicleid];
	    
	        if (IsPlayerConnected(playerid) and warInfo[warCreated]) {
	        
				static
				    playerOrg;

				playerOrg = GetPlayerOrg(playerid);

				if (warIsOrgParticipe(playerOrg) and IsPointInDynamicArea(warInfo[warArea], x, y, z)) {

                    warOrgVDeaths[playerOrg] ++;

					warOrgPoints[playerOrg] -= WAR_VEHICLE_DEATH_POINTS;
					
					if (warOrgPoints[playerOrg] < 0) {
					    warOrgPoints[playerOrg] = 0;
					}
					
					new string[128];

					format(string, sizeof string, "| GUERRA | O veículo %s da org %s foi explodido na zona de guerra, a org perdeu %d pontos.", getVehicleName(vehicleid), GetOrgName(playerOrg), WAR_VEHICLE_DEATH_POINTS);
					warSendMessage(string, GetPlayerColor(playerid));
				}
	        }
	    }
	}
	#if defined warOnVehicleDeath
	    warOnVehicleDeath(vehicleid, killerid);
	#endif
	return 1;
}
#if defined _ALS_OnVehicleDeath
	#undef OnVehicleDeath
#else
	#define _ALS_OnVehicleDeath
#endif
#define OnVehicleDeath warOnVehicleDeath
#if defined warOnVehicleDeath
    forward warOnVehicleDeath(vehicleid, killerid);
#endif

public OnPlayerDisconnect(playerid, reason) {

	static
	    playerOrg;

	playerOrg = GetPlayerOrg(playerid);

	if (warIsOrgParticipe(playerOrg) and warIsPlayerIn(playerid)) {

		warOrgPoints[playerOrg] -= WAR_DISCONNECT_POINTS;

		if (warOrgPoints[playerOrg] < 0) {
		    warOrgPoints[playerOrg] = 0;
		}
		
		new string[128];

		format(string, sizeof string, "| GUERRA | %s desconectou dentro da zona de guerra, a org perdeu %d pontos.", PlayerName[playerid], WAR_DISCONNECT_POINTS);
		warSendMessage(string, GetPlayerColor(playerid));
		print(string);
		
	}
	#if defined warOnPlayerDisconnect
	    warOnPlayerDisconnect(playerid, reason);
	#endif
	return 1;
}
#if defined _ALS_OnPlayerDisconnect
	#undef OnPlayerDisconnect
#else
	#define _ALS_OnPlayerDisconnect
#endif
#define OnPlayerDisconnect warOnPlayerDisconnect
#if defined warOnPlayerDisconnect
    forward warOnPlayerDisconnect(playerid, reason);
#endif

public OnPlayerEnterDynamicArea(playerid, areaid) {

	if (warInfo[warArea] == areaid) {

		if (warIsOrgParticipe(GetPlayerOrg(playerid))) {
		
			new string[75];

			SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você entrou na zona de guerra.");
			format(string, sizeof string, "| GUERRA | %s entrou na zona de guerra", PlayerName[playerid]);
			warSendMessage(string, GetPlayerColor(playerid));
		}
	}

	#if defined warOnPlayerEnterDynamicArea
	    warOnPlayerEnterDynamicArea(playerid, areaid);
	#endif
	return 1;
}
#if defined _ALS_OnPlayerEnterDynamicArea
	#undef OnPlayerEnterDynamicArea
#else
	#define _ALS_OnPlayerEnterDynamicArea
#endif
#define OnPlayerEnterDynamicArea warOnPlayerEnterDynamicArea
#if defined warOnPlayerEnterDynamicArea
    forward warOnPlayerEnterDynamicArea(playerid, areaid);
#endif

public OnPlayerLeaveDynamicArea(playerid, areaid) {

	if (warInfo[warArea] == areaid) {
	    
		if (warIsOrgParticipe(GetPlayerOrg(playerid))) {
		
		    new string[75];

		    SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você saiu da zona de guerra.");
			format(string, sizeof string, "| GUERRA | %s saiu da zona de guerra", PlayerName[playerid]);
			warSendMessage(string, GetPlayerColor(playerid));
		}
	}

	#if defined warOnPlayerLeaveDynamicArea
	    warOnPlayerLeaveDynamicArea(playerid, areaid);
	#endif
	return 1;
}
#if defined _ALS_OnPlayerLeaveDynamicArea
	#undef OnPlayerLeaveDynamicArea
#else
	#define _ALS_OnPlayerLeaveDynamicArea
#endif
#define OnPlayerLeaveDynamicArea warOnPlayerLeaveDynamicArea
#if defined warOnPlayerLeaveDynamicArea
    forward warOnPlayerLeaveDynamicArea(playerid, areaid);
#endif


stock warCreateTextdraws() {
	textWar[0] = TextDrawCreate(4.000000, 180.000000, "usebox");
	TextDrawBackgroundColor(textWar[0], 0);
	TextDrawFont(textWar[0], 1);
	TextDrawLetterSize(textWar[0], 0.500000, 13.000000);
	TextDrawColor(textWar[0], 0);
	TextDrawSetOutline(textWar[0], 0);
	TextDrawSetProportional(textWar[0], 1);
	TextDrawSetShadow(textWar[0], 1);
	TextDrawUseBox(textWar[0], 1);
	TextDrawBoxColor(textWar[0], 336860260);
	TextDrawTextSize(textWar[0], 81.000000, 0.000000);
	TextDrawSetSelectable(textWar[0], 0);

	textWar[1] = TextDrawCreate(18.000000, 176.000000, "Guerra");
	TextDrawBackgroundColor(textWar[1], 0);
	TextDrawFont(textWar[1], 0);
	TextDrawLetterSize(textWar[1], 0.599999, 1.600000);
	TextDrawColor(textWar[1], -236);
	TextDrawSetOutline(textWar[1], 0);
	TextDrawSetProportional(textWar[1], 1);
	TextDrawSetShadow(textWar[1], 1);
	TextDrawSetSelectable(textWar[1], 0);

	textWar[2] = TextDrawCreate(3.000000, 193.000000, "tempo restante: 25:47~n~total grana: $59.574");
	TextDrawBackgroundColor(textWar[2], 0);
	TextDrawFont(textWar[2], 2);
	TextDrawLetterSize(textWar[2], 0.160000, 0.899999);
	TextDrawColor(textWar[2], -1258291406);
	TextDrawSetOutline(textWar[2], 0);
	TextDrawSetProportional(textWar[2], 1);
	TextDrawSetShadow(textWar[2], 1);
	TextDrawSetSelectable(textWar[2], 0);

	textWar[3] = TextDrawCreate(3.000000, 214.000000, "EXE~n~~n~~n~FAR~n~~n~~n~EIS~n~~n~~n~GIS");
	TextDrawBackgroundColor(textWar[3], 0);
	TextDrawFont(textWar[3], 1);
	TextDrawLetterSize(textWar[3], 0.230000, 0.799999);
	TextDrawColor(textWar[3], -1);
	TextDrawSetOutline(textWar[3], 0);
	TextDrawSetProportional(textWar[3], 1);
	TextDrawSetShadow(textWar[3], 1);
	TextDrawSetSelectable(textWar[3], 0);

	textWar[4] = TextDrawCreate(23.000000, 217.000000, "barra");
	TextDrawBackgroundColor(textWar[4], 0);
	TextDrawFont(textWar[4], 1);
	TextDrawLetterSize(textWar[4], 0.500000, 0.300000);
	TextDrawColor(textWar[4], 0);
	TextDrawSetOutline(textWar[4], 0);
	TextDrawSetProportional(textWar[4], 1);
	TextDrawSetShadow(textWar[4], 1);
	TextDrawUseBox(textWar[4], 1);
	TextDrawBoxColor(textWar[4], 50);
	TextDrawTextSize(textWar[4], 76.000000, 0.000000);
	TextDrawSetSelectable(textWar[4], 0);

	textWar[5] = TextDrawCreate(23.000000, 238.000000, "barra");
	TextDrawBackgroundColor(textWar[5], 0);
	TextDrawFont(textWar[5], 1);
	TextDrawLetterSize(textWar[5], 0.500000, 0.300000);
	TextDrawColor(textWar[5], 0);
	TextDrawSetOutline(textWar[5], 0);
	TextDrawSetProportional(textWar[5], 1);
	TextDrawSetShadow(textWar[5], 1);
	TextDrawUseBox(textWar[5], 1);
	TextDrawBoxColor(textWar[5], 50);
	TextDrawTextSize(textWar[5], 76.000000, 0.000000);
	TextDrawSetSelectable(textWar[5], 0);

	textWar[6] = TextDrawCreate(23.000000, 260.000000, "barra");
	TextDrawBackgroundColor(textWar[6], 0);
	TextDrawFont(textWar[6], 1);
	TextDrawLetterSize(textWar[6], 0.500000, 0.300000);
	TextDrawColor(textWar[6], 0);
	TextDrawSetOutline(textWar[6], 0);
	TextDrawSetProportional(textWar[6], 1);
	TextDrawSetShadow(textWar[6], 1);
	TextDrawUseBox(textWar[6], 1);
	TextDrawBoxColor(textWar[6], 50);
	TextDrawTextSize(textWar[6], 76.000000, 0.000000);
	TextDrawSetSelectable(textWar[6], 0);

	textWar[7] = TextDrawCreate(23.000000, 281.000000, "barra");
	TextDrawBackgroundColor(textWar[7], 0);
	TextDrawFont(textWar[7], 1);
	TextDrawLetterSize(textWar[7], 0.500000, 0.300000);
	TextDrawColor(textWar[7], 0);
	TextDrawSetOutline(textWar[7], 0);
	TextDrawSetProportional(textWar[7], 1);
	TextDrawSetShadow(textWar[7], 1);
	TextDrawUseBox(textWar[7], 1);
	TextDrawBoxColor(textWar[7], 50);
	TextDrawTextSize(textWar[7], 76.000000, 0.000000);
	TextDrawSetSelectable(textWar[7], 0);

	textWar[8] = TextDrawCreate(23.000000, 217.000000, "progress");
	TextDrawBackgroundColor(textWar[8], 0);
	TextDrawFont(textWar[8], 1);
	TextDrawLetterSize(textWar[8], 0.500000, 0.300000);
	TextDrawColor(textWar[8], 0);
	TextDrawSetOutline(textWar[8], 0);
	TextDrawSetProportional(textWar[8], 1);
	TextDrawSetShadow(textWar[8], 1);
	TextDrawUseBox(textWar[8], 1);
	TextDrawBoxColor(textWar[8], -156);
	TextDrawTextSize(textWar[8], 36.000000, 0.000000);
	TextDrawSetSelectable(textWar[8], 0);

	textWar[9] = TextDrawCreate(23.000000, 238.000000, "progress");
	TextDrawBackgroundColor(textWar[9], 0);
	TextDrawFont(textWar[9], 1);
	TextDrawLetterSize(textWar[9], 0.500000, 0.300000);
	TextDrawColor(textWar[9], 0);
	TextDrawSetOutline(textWar[9], 0);
	TextDrawSetProportional(textWar[9], 1);
	TextDrawSetShadow(textWar[9], 1);
	TextDrawUseBox(textWar[9], 1);
	TextDrawBoxColor(textWar[9], -156);
	TextDrawTextSize(textWar[9], 26.000000, 0.000000);
	TextDrawSetSelectable(textWar[9], 0);

	textWar[10] = TextDrawCreate(23.000000, 260.000000, "progress");
	TextDrawBackgroundColor(textWar[10], 0);
	TextDrawFont(textWar[10], 1);
	TextDrawLetterSize(textWar[10], 0.500000, 0.300000);
	TextDrawColor(textWar[10], 0);
	TextDrawSetOutline(textWar[10], 0);
	TextDrawSetProportional(textWar[10], 1);
	TextDrawSetShadow(textWar[10], 1);
	TextDrawUseBox(textWar[10], 1);
	TextDrawBoxColor(textWar[10], -156);
	TextDrawTextSize(textWar[10], 54.000000, 0.000000);
	TextDrawSetSelectable(textWar[10], 0);

	textWar[11] = TextDrawCreate(23.000000, 281.000000, "progress");
	TextDrawBackgroundColor(textWar[11], 0);
	TextDrawFont(textWar[11], 1);
	TextDrawLetterSize(textWar[11], 0.500000, 0.300000);
	TextDrawColor(textWar[11], 0);
	TextDrawSetOutline(textWar[11], 0);
	TextDrawSetProportional(textWar[11], 1);
	TextDrawSetShadow(textWar[11], 1);
	TextDrawUseBox(textWar[11], 1);
	TextDrawBoxColor(textWar[11], -156);
	TextDrawTextSize(textWar[11], 39.000000, 0.000000);
	TextDrawSetSelectable(textWar[11], 0);

	textWar[12] = TextDrawCreate(20.000000, 222.000000, "K: 0   D: 0~n~~n~~n~K: 0   D: 0~n~~n~~n~K: 0   D: 0~n~~n~~n~K: 0   D: 0");
	TextDrawBackgroundColor(textWar[12], 0);
	TextDrawFont(textWar[12], 2);
	TextDrawLetterSize(textWar[12], 0.170000, 0.799999);
	TextDrawColor(textWar[12], -206);
	TextDrawSetOutline(textWar[12], 0);
	TextDrawSetProportional(textWar[12], 1);
	TextDrawSetShadow(textWar[12], 1);
	TextDrawSetSelectable(textWar[12], 0);

	textWar[13] = TextDrawCreate(75.000000, 214.000000, "0000~n~~n~~n~0000~n~~n~~n~0000~n~~n~~n~0000~n~");
	TextDrawAlignment(textWar[13], 3);
	TextDrawBackgroundColor(textWar[13], 0);
	TextDrawFont(textWar[13], 2);
	TextDrawLetterSize(textWar[13], 0.150000, 0.799999);
	TextDrawColor(textWar[13], -922747086);
	TextDrawSetOutline(textWar[13], 0);
	TextDrawSetProportional(textWar[13], 1);
	TextDrawSetShadow(textWar[13], 1);
	TextDrawSetSelectable(textWar[13], 0);
}

stock atentadoCreateTextdraws() {

	textAtentado = TextDrawCreate(3.000000, 193.000000, "tempo restante: 25:47~n~total grana: $59.574");
	TextDrawBackgroundColor(textAtentado, 0);
	TextDrawFont(textAtentado, 2);
	TextDrawLetterSize(textAtentado, 0.160000, 0.899999);
	TextDrawColor(textAtentado, -1258291406);
	TextDrawSetOutline(textAtentado, 0);
	TextDrawSetProportional(textAtentado, 1);
	TextDrawSetShadow(textAtentado, 1);
	TextDrawSetSelectable(textAtentado, 0);
}





