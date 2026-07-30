/*___________________________________________________________________

*	Módulo: Casas       ( Última atualização: 11/03/2020 )

*	Programador: Theus_Crazzy


*	Módulos interligados:

		- /props/houses/furniture       (Móveis)
		- /props/houses/aluguel

___________________________________________________________________*/


// Enumerador | HouseInfo
enum hInfo
{
	casa_ID,
	casa_level,
	casa_dono[MAX_PLAYER_NAME],
	casa_designer[MAX_PLAYER_NAME],
	Float:entrada_x,
	Float:entrada_y,
	Float:entrada_z,
	Float:saida_x,
	Float:saida_y,
	Float:saida_z,
	Float:casa_rotacao,
	casa_valortipo,
	casa_valor,
	casa_interior,
	casa_world,
	casa_despesas,
	casa_vencimento,
	Text3D:casa_label,
	pickup_entrada,
	pickup_saida,
	bool:casa_fechadura,
};
new HouseInfo[MAX_HOUSES][hInfo];

// -----------------------------------------------------------------

// Enumerador | Aluguel
enum rentinfo
{
	bool:aluguel,
	valor_aluguel,
	inquilino[MAX_PLAYER_NAME],
};
new RentInfo[MAX_HOUSES][rentinfo];

// -----------------------------------------------------------------

// Enumerador | Oferta de casas (para Imobiliárias e Governo)
enum houseoffer
{
	ofertada,
	valor_oferta,
};
new HouseOffer[MAX_HOUSES][houseoffer];

// -----------------------------------------------------------------

new
	selectHouse[MAX_PLAYERS][MAX_HOUSES],
	Iterator:House<MAX_HOUSES>,
	Timer:timer_hide_screen[MAX_PLAYERS]
;

// -----------------------------------------------------------------

/*stock load_Houses() // Carregar todas as casas...
{
	mysql_tquery(mySQL_Server, "SELECT * FROM `casas` ORDER BY `id` ASC", "OnMySQL_LoadHouses");
}

serverCallback: OnMySQL_LoadHouses()
{
    new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    new name_player[MAX_PLAYER_NAME];
	
        for(new load_houses; load_houses != row_count; load_houses++)
        {
            Iter_Add(House, load_houses);
        
            cache_get_value_name_int(load_houses, "id", HouseInfo[load_houses][casa_ID]);
            
            cache_get_value_name(load_houses, "dono", name_player);
            format(HouseInfo[load_houses][casa_dono], MAX_PLAYER_NAME, name_player);
            
            cache_get_value_name_float(load_houses, "entrada_x", HouseInfo[load_houses][entrada_x]);
            cache_get_value_name_float(load_houses, "entrada_y", HouseInfo[load_houses][entrada_y]);
            cache_get_value_name_float(load_houses, "entrada_z", HouseInfo[load_houses][entrada_z]);
            cache_get_value_name_float(load_houses, "saida_x", HouseInfo[load_houses][saida_x]);
            cache_get_value_name_float(load_houses, "saida_y", HouseInfo[load_houses][saida_y]);
            cache_get_value_name_float(load_houses, "saida_z", HouseInfo[load_houses][saida_z]);
            cache_get_value_name_float(load_houses, "rotacao", HouseInfo[load_houses][casa_rotacao]);
            
            cache_get_value_name_int(load_houses, "level", HouseInfo[load_houses][casa_level]);
            cache_get_value_name_int(load_houses, "valor_tipo", HouseInfo[load_houses][casa_valortipo]);
            cache_get_value_name_int(load_houses, "valor", HouseInfo[load_houses][casa_valor]);
            cache_get_value_name_int(load_houses, "interior", HouseInfo[load_houses][casa_interior]);
            cache_get_value_name_int(load_houses, "world", HouseInfo[load_houses][casa_world]);
            cache_get_value_name_int(load_houses, "fechadura", HouseInfo[load_houses][casa_fechadura]);
            
            cache_get_value_name(load_houses, "designer", name_player);
            format(HouseInfo[load_houses][casa_designer], MAX_PLAYER_NAME, name_player);
            
            // Sistema de aluguel
            cache_get_value_name_int(load_houses, "aluguel", RentInfo[load_houses][aluguel]);
            cache_get_value_name_int(load_houses, "valor_aluguel", RentInfo[load_houses][valor_aluguel]);
            
            cache_get_value_name(load_houses, "inquilino", name_player);
            format(RentInfo[load_houses][inquilino], MAX_PLAYER_NAME, name_player);
            
            updateHouseStats(load_houses, true);
        }
        printf("<< CASAS >>: %d casas foram carregadas.", row_count);
	}
	else print("<< CASAS >>: Erro ao carregar as casas.");
}*/

stock CheckLimitHouses(playerid)
{
	if (CountHouses(playerid) >= 1 && PlayerInfo[playerid][pVIP] < 2) return false;

	if (CountHouses(playerid) >= 2 && PlayerInfo[playerid][pVIP] < 5) return false;

	if (CountHouses(playerid) >= 3 && PlayerInfo[playerid][pVIP] < 7) return false;

	if (CountHouses(playerid) >= MAX_PLAYER_HOUSES) return false;
	
	return true;
}

stock GetPlayerHouse(playerid)
{
	foreach(new casaid : House)
	{
		if (IsPlayerInRangeOfPoint(playerid, 3.0, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z])) return casaid;
	}
	return INVALID_HOUSE_ID;
}

stock LocalizarHouse(playerid, casaid)
{
	new string[52];

	SetPlayerCheckpoint(playerid, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z], 4.0);

	format(string, sizeof string, "A casa ID: %d foi marcada em seu mapa.", casaid);
	SendClientMessage(playerid, COLOR_NEWS, string);
}

stock CountHouses(playerid)
{
	new countHouses = 0;

	for (new House; House < sizeof(HouseInfo); House++)
	{
		if (!strcmp(PlayerName[playerid], HouseInfo[House][casa_dono], false))
		    countHouses ++;
	}
	return countHouses;
}

stock HouseTypeValue(casaid, bool:type_gametext = false)
{
    new valuetype[15];

	switch (HouseInfo[casaid][casa_valortipo])
	{
		case VALOR_TYPE_GRANA:
		{
		    if (!type_gametext)
				valuetype = "{00AA00}$";
			else
			    valuetype = "~g~$";

		}
		case VALOR_TYPE_CASH:
		{
		    if (!type_gametext)
				valuetype = "{00BFFF}C$";
            else
			    valuetype = "~b~~h~C$";
		}
 	}
 	return valuetype;
}

stock Float:GetXYInFrontOfHouse(casaid, &Float:q, &Float:w, Float:distance)
{
	new Float:rotacao_casa = HouseInfo[casaid][casa_rotacao];

	q -= (distance * floatsin(-rotacao_casa, degrees));
	w -= (distance * floatcos(-rotacao_casa, degrees));

	return rotacao_casa;
}

CMD:testar(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

	new casaid = GetPlayerHouse(playerid);

    StartScreen_HouseBuy(playerid, casaid);

	return true;
}

stock StartScreen_HouseBuy(playerid, casaid)
{
    TogglePlayerControllable(playerid, false);

	new string[60],
		Float:house_x = HouseInfo[casaid][entrada_x],
		Float:house_y = HouseInfo[casaid][entrada_y],
		Float:house_z = HouseInfo[casaid][entrada_z];
		
	format(string, sizeof(string), "~w~Casa adquirida~n~-%s%s", HouseTypeValue(casaid, true), FormatGrana(HouseInfo[casaid][casa_valor]));
	GameTextForPlayer(playerid, string, 3000, 0);
    
    SetPlayerCameraLookAt(playerid, house_x, house_y, house_z);
    
    GetXYInFrontOfHouse(casaid, house_x, house_y, 15.0);
	SetPlayerCameraPos(playerid, house_x, house_y, house_z + 1.0);

	PlayerPlaySound(playerid, 182, 0.0, 0.0, 0.0);
	
	timer_hide_screen[playerid] = defer timerHideScreen[7000](playerid);
}

timer timerHideScreen[7000](playerid)
{
    SetCameraBehindPlayer(playerid);
    TogglePlayerControllable(playerid, true);
    PlayerPlaySound(playerid, 0, 0.0, 0.0, 0.0);
}

stock venderHouse(playerid, casaid)
{
	HouseInfo[casaid][casa_fechadura] = true;

	strmid(HouseInfo[casaid][casa_dono], "Ninguem", 0, strlen("Ninguem"), MAX_PLAYER_NAME);
}

stock IsHouseOwner(casaid)
{
    if (!strcmp("Ninguem", HouseInfo[casaid][casa_dono], false))
		return false;
		
	return true;
}

stock IsOwnerHouse(playerid, casaid)
{
	if (casaid == INVALID_HOUSE_ID) return false;

	if (!strcmp(PlayerName[playerid], HouseInfo[casaid][casa_dono], false))
	    return true;
	    
	else if (whiteList_Fundadores(playerid))
	    return true;

	return false;
}

stock IsHouseInquilino(casaid)
{
    if (!strcmp("Ninguem", RentInfo[casaid][inquilino], false))
		return false;

	return true;
}
	
stock IsInquilinoHouse(playerid, casaid)
{
    if (casaid == INVALID_HOUSE_ID) return false;
    
    if (!strcmp(PlayerName[playerid], RentInfo[casaid][inquilino], false))
	    return true;
		
	return false;
}

stock IsPlayerInImobiliaria(playerid)
{
    if (IsPlayerInRangeOfPoint(playerid, 10.0, 0.0, 0.0, 0.0))
    {
        PlayerInfo[playerid][real_state] = 998;
        return true;
    }
	else if (IsPlayerInRangeOfPoint(playerid, 10.0, 1.0, 1.0, 1.0))
	{
	    switch (currentInt[playerid])
	    {
	    	case PROP_ID_IMOBILIARIA_LS:
			{
				PlayerInfo[playerid][real_state] = currentInt[playerid];
				return true;
			}
			default: return false;
    	}
 	}

	return false;
}

CMD:casa(playerid, params[])
{
    if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /casa (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: comprar | vender");

	    if (PlayerInfo[playerid][pAdmin] > 1337)
	    	SendClientMessage(playerid, COLOR_GRAD1, "NOMES: ir | editar | rotacao | trazerint");
	    	
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new null[25], string[128];

	if (!strcmp(params, "ajuda", true))
	{
		MEGAString[0] = EOS;

		strcat(MEGAString, "\n{797978}Funcionamento: {FFFFFF}Você poderá usar sua casa para:\n");
		strcat(MEGAString, "        {797978}1. {FFFFFF}Alugar para alguém.\n");
		strcat(MEGAString, "        {797978}2. {FFFFFF}Cozinhar em um fogão.\n");
		strcat(MEGAString, "        {797978}3. {FFFFFF}Decorar ela ou contratar um Designer de Interiores\n");
		strcat(MEGAString, "        {FF0000}OBS: {FFFFFF}Estamos desenvolvendo mais funções.\n\n");

		strcat(MEGAString, "{797978}Comprando uma casa: {FFFFFF}Você pode encontrar casas á venda pelo /gps » Casas » Localizar casas á venda.\n");
		strcat(MEGAString, "        {797978}1. {FFFFFF}Use o comando /casa comprar para adquirir uma casa á venda.\n");
		strcat(MEGAString, "        {797978}2. {FFFFFF}Você precisa ter o nível, dinheiro ou cash necessário definido na casa para compra-la.\n\n");

		strcat(MEGAString, "{797978}Vendendo uma casa: {FFFFFF}Você vai fazer uma proposta á algum player, governo ou imobiliária:\n");
		strcat(MEGAString, "        {797978}1. {FFFFFF}Para vender sua casa, você precisa usar o comando /casa vender (no governo ou em uma imobiliária).\n");
		strcat(MEGAString, "        {797978}2. {FFFFFF}Você não conseguirá vender em imediato, o governo ou a imobiliária precisa aceitar sua propósta.\n");
		strcat(MEGAString, "        {FF0000}OBS: {FFFFFF}Você também pode negociar com um jogador para vender a casa.\n\n");

		strcat(MEGAString, "{797978}Móveis: \n{FFFFFF}Use o comando /moveis ajuda\n\n");

		ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{797978}Ajuda aluguel", MEGAString, "Entendi", "");

		return true;
	}
	
	else if (!strcmp(params, "comprar", true))
	{
		new casaid = GetPlayerHouse(playerid);
	    if (IsHouseOwner(casaid)) return SendClientMessage(playerid, -1, "A casa não está á venda.");
	    
	    if (!CheckLimitHouses(playerid)) return SendClientMessage(playerid, -1, "O seu nível de sócio não permite ter mais casas. Use: /minhascasas.");
	    
	    if (PlayerInfo[playerid][pVIP] < 3 && PlayerInfo[playerid][pLevel] < HouseInfo[casaid][casa_level])
			return SendClientMessage(playerid, -1, "Você não tem nível suficiente para comprar essa casa.");
	    
	    switch (HouseInfo[casaid][casa_valortipo])
	    {
	        case VALOR_TYPE_GRANA:
	        {
				if (GetPlayerMoney(playerid) < HouseInfo[casaid][casa_valor]) return SendClientMessage(playerid, -1, "Você não tem dinheiro suficiente para comprar essa casa.");
				
				GivePlayerMoney(playerid, -HouseInfo[casaid][casa_valor]);
			}
			case VALOR_TYPE_CASH:
			{
				if (GetPlayerCash(playerid) < HouseInfo[casaid][casa_valor]) return SendClientMessage(playerid, -1, "Você não tem cash suficiente para comprar essa casa.");
				
				PlayerInfo[playerid][pCashVip] -= HouseInfo[casaid][casa_valor];
			}
		}

	    StartScreen_HouseBuy(playerid, casaid);

		format(HouseInfo[casaid][casa_dono], MAX_PLAYER_NAME, PlayerName[playerid]);

    	format(string, sizeof string, "<< Casas >> Você comprou a casa em %s por %s%s{FFA500}, use /casa ajuda para ver os comandos.",
		GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]), HouseTypeValue(casaid), FormatGrana(HouseInfo[casaid][casa_valor]));
		SendClientMessage(playerid, COLOR_NEWS, string);
		SendClientMessage(playerid, COLOR_NEWS, "<< Casas >> Pague as despesas da casa em uma Lotérica á cada 15 dias para que ela não seja vendida automaticamente.");
		
		Log::("casas", "%s comprou a casa %d", PlayerName[playerid], casaid);
		
		new query[128];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `dono` = '%e' WHERE `id` = '%d'", PlayerName[playerid], casaid);
		mysql_tquery(mySQL_Server, query);

		updateHouseStats(casaid);
		
		CheckConquista(playerid, Conquista_Casa);

		return true;
	}

    else if (!strcmp(params, "vender", true))
    {
        //if (!IsPlayerInImobiliaria(playerid)) return SendClientMessage(playerid, -1 ,"Você não está em um local de vender casas (/gps » Casas » Imobiliárias ou Governo).");

        new casaid = GetPlayerHouse(playerid);
	    
	    strmid(HouseInfo[casaid][casa_dono], "Ninguem", 0, strlen("Ninguem"), MAX_PLAYER_NAME);

		new query[85];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `dono` = 'Ninguem' WHERE `id` = '%d'", casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);
    }
	
	// Comandos de administradores (1337+)
	else if (strfind(params, "ir", true) != -1)
	{
	    if (PlayerInfo[playerid][pAdmin] < 1337) return SendClientMessage(playerid, -1 ,"Você não tem autorização para usar esse comando.");

		new casaid;
		if (sscanf(params, "s[25]d", null, casaid)) return SendClientMessage(playerid, -1, "Modo de uso: /casa ir (id da casa)");

		SetPlayerPos(playerid, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]);

		format(string, sizeof string, "ScripterCmd: %s (%d) foi até a casa %d.", PlayerName[playerid], playerid, casaid);
		SendMessageToLog(string);

		return true;
	}
	
	else if (strfind(params, "editar", true) != -1)
	{
	    if (!whiteList_Fundadores(playerid)) return SendClientMessage(playerid, -1 ,"Você não tem autorização para usar esse comando.");

     	new casaid = GetPlayerHouse(playerid);

		new tipo_preco, preco, level;
		if (sscanf(params, "s[25]ddd", null, tipo_preco, preco, level))
		{
			SendClientMessage(playerid, -1, "Modo de uso: /casa editar (tipo do preço) (preço) (level)");
			SendClientMessage(playerid, COLOR_GRAD1, "Tipo do preço: (Dinheiro) 0 | (Cash) 1");
			
			return true;
		}
		
		HouseInfo[casaid][casa_valortipo] 	= tipo_preco;
		HouseInfo[casaid][casa_valor] 		= preco;
		HouseInfo[casaid][casa_level] 		= level;
		
		new query[140];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `valor_tipo` = '%d',`valor` = '%d',`level` = '%d' WHERE `id` = '%d'", tipo_preco, preco, level, casaid);
		mysql_tquery(mySQL_Server, query);

		format(string, sizeof string, "ScripterCmd: %s (%d) alterou o valor da casa %d para %s%s.", PlayerName[playerid], playerid, casaid, HouseTypeValue(casaid), FormatGrana(HouseInfo[casaid][casa_valor]));
		SendMessageToLog(string);
		
		updateHouseStats(casaid);

		return true;
	}

	else if (!strcmp(params, "rotacao", true))
	{
	    if (!whiteList_Fundadores(playerid)) return SendClientMessage(playerid, -1 ,"Você não tem autorização para usar esse comando.");
	
	    new Float:setAngle;
		new casaid = GetPlayerHouse(playerid);

		GetPlayerFacingAngle(playerid, setAngle);
	    HouseInfo[casaid][casa_rotacao] = setAngle;
	    
	    new query[85];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `rotacao` = '%f' WHERE `id` = '%d'", setAngle, casaid);
		mysql_tquery(mySQL_Server, query);

		format(string, sizeof string, "ScripterCmd: %s (%d) ajustou a rotação da casa %d.", PlayerName[playerid], playerid, casaid);
		SendMessageToLog(string);

		return true;
	}
	
	else if (strfind(params, "trazerint", true) != -1)
	{
		if (!whiteList_Fundadores(playerid)) return SendClientMessage(playerid, -1 ,"Você não tem autorização para usar esse comando.");

	    new casaid;
		if (sscanf(params, "d", null, casaid)) return SendClientMessage(playerid, -1, "Modo de uso: /casa trazerint (id da casa)");

		new Float:playerPos[3];

		GetPlayerPos(playerid, playerPos[0], playerPos[1], playerPos[2]);

		HouseInfo[casaid][saida_x] = playerPos[0];
		HouseInfo[casaid][saida_y] = playerPos[1];
		HouseInfo[casaid][saida_z] = playerPos[2];
		HouseInfo[casaid][casa_interior] = GetPlayerInterior(playerid);
		
		new query[85];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `saida_x` = '%f',`saida_y` = '%f',`saida_z` = '%f', `casa_interior` = '%d' WHERE `id` = '%d'",
		playerPos[0], playerPos[1], playerPos[2], GetPlayerInterior(playerid), casaid);
		mysql_tquery(mySQL_Server, query);

		format(string, sizeof string, "ScripterCmd: %s (%d) trocou o interior da casa %d.", PlayerName[playerid], playerid, casaid);
		SendMessageToLog(string);

		return true;
	}
	return 1;
}

stock SetPlayerPosHouse(playerid, Float:x, Float:y, Float:z)
{
    SetPlayerPos(playerid, x, y, z);

    TogglePlayerControllable(playerid, false);
    GameTextForPlayer(playerid, "_~n~_~n~_~n~_~n~_~n~~g~~h~~h~aguarde...", 3000, 3);
    
    Streamer_UpdateEx(playerid, x, y, z, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), STREAMER_TYPE_OBJECT, 3000, 1);

    return true;
}

stock SaveSetPlayerInterior(playerid, interior)
{
    SetPlayerInterior(playerid, interior);
    PlayerInfo[playerid][pInt] = interior;
}

stock IsPlayerEntryHouse(playerid)
{
	new casaid = PlayerInfo[playerid][casa_atual];

    if (casaid != INVALID_HOUSE_ID)
	{
		if (PlayerToPoint(5.0, playerid, HouseInfo[casaid][saida_x], HouseInfo[casaid][saida_y], HouseInfo[casaid][saida_z]))
		{
			SaveSetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			PlayerInfo[playerid][pLocal] = 255;
			
			SetPlayerPosHouse(playerid, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]);
			PlayerInfo[playerid][casa_atual] = INVALID_HOUSE_ID;
		}
	}

	foreach(new casas : House)
	{
		if (IsPlayerInRangeOfPoint(playerid, 3.0, HouseInfo[casas][entrada_x], HouseInfo[casas][entrada_y], HouseInfo[casas][entrada_z]))
		{
			if (IsOwnerHouse(playerid, casas) || IsInquilinoHouse(playerid, casas) || !HouseInfo[casas][casa_fechadura] || PlayerInfo[playerid][pAdmin] >= 1337)
			{
				SaveSetPlayerInterior(playerid, HouseInfo[casas][casa_interior]);
				SetPlayerVirtualWorld(playerid, HouseInfo[casas][casa_world]);
				PlayerInfo[playerid][pLocal] = casas;
				
				SetPlayerPosHouse(playerid, HouseInfo[casas][saida_x], HouseInfo[casas][saida_y], HouseInfo[casas][saida_z]);
				PlayerInfo[playerid][casa_atual] = casas;
			}
			else
			{
				GameTextForPlayer(playerid, "~r~Porta fechada", 3000, 1);
			}
		}
	}
}

CMD:contratar(playerid, params[])
{
    if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /contratar (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: designer");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new null[25], string[95];

    if (strfind(params, "designer", true) != -1)
    {
        new idPlayer;
		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /contratar designer (id do jogador)");

	    new casaid = GetPlayerHouse(playerid);
	    if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não está próximo á uma casa sua.");

	    if (!IsPlayerConnected(idPlayer) && !playerLogado[idPlayer]) return SendClientMessage(playerid, -1, "Este jogador não está conectado/logado no servidor.");

		if (!ProxDetectorS(5.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

		if (!PlayerIsDesignInterior(idPlayer)) return SendClientMessage(playerid, -1, "Este jogador não é um designer de interiores.");

	   	format(string, sizeof string, "<< Casas >> Você foi contratado por %s para decorar a casa %d.", PlayerName[playerid], casaid);
	   	SendClientMessage(idPlayer, COLOR_NEWS, string);

	   	format(string, sizeof string, "<< Casas >> Você acaba de contratar %s como designer de sua casa %d.", PlayerName[idPlayer], casaid);
	   	SendClientMessage(playerid, COLOR_NEWS, string);

		format(HouseInfo[casaid][casa_designer], MAX_PLAYER_NAME, PlayerName[idPlayer]);

		format(string, sizeof(string), "[CASA %d]: %s contratou o designer %s para a casa.", casaid, PlayerName[playerid], PlayerName[idPlayer]);
		server_log("casas", string);
		
		new query[85];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `designer` = '%e' WHERE `id` = '%d'", PlayerName[idPlayer], casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);
		
		return true;
	}
	return 1;
}

CMD:casasdesign(playerid)
{
    if(!playerLogado[playerid])return 1;

	if (!PlayerIsDesignInterior(playerid)) {
	    return SendClientMessage(playerid, -1, " Você não é um Designer de Interiores !");
	}

	MEGAString[0] = EOS;
	new
	    string[178],
	    design = 0
	;

	for(new h; h < sizeof(HouseInfo); h++)
	{
	    if(!strcmp(PlayerName[playerid], HouseInfo[h][casa_designer], true)) {

	    	format(string, sizeof string, "{FFFFFF} » {AAAAAA}Você é decorador da casa: %d\n", h);
	    	strcat(MEGAString, string);
	    	design = 1;
		}
	}
	if(!design) {
	    return SendClientMessage(playerid, -1, " Você não é Designer de nenhuma casa !");
	}

	ShowPlayerDialog(playerid, 8724, DIALOG_STYLE_LIST, "» Casas que você é design", MEGAString, #Fechar, "");
	return true;
}

CMD:minhascasas(playerid)
{
    new listitem, string[121];

    foreach(new casas : House)
	{
	    if (IsOwnerHouse(playerid, casas))
		{
		    MEGAString[0] = EOS;

			strcat(MEGAString, "ID e Local\tDespesas\tInquilino/Último Login\tVencimento\n");

		    new casaid = HouseInfo[casas][casa_ID];

			format(string, sizeof string, "{9C9C9C}%d em %s\t{00AA00}$%s\t{FFF000}%s {9C9C9C}%s\t{FFFFFF}%d dias\n", casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]),
			FormatGrana(HouseInfo[casaid][casa_despesas]), RentInfo[casaid][inquilino], PlayerIsUltimoLogin(RentInfo[casaid][inquilino]), GetHouseDaysDate(casaid));
			strcat(MEGAString, string);

			selectHouse[playerid][listitem] = casaid;
			listitem ++;

			ShowPlayerDialog(playerid, 41, DIALOG_STYLE_TABLIST_HEADERS, "Localizar casa", MEGAString, "Localizar", "Fechar");
			
			return true;
		}
	}
	return SendClientMessage(playerid, -1, "Você não tem uma casa.");
}

			/*SendClientMessageInRange(15.0, playerid, "Secretário Isac diz: Selecione a casa que deseja ofertar para o governo, ou que deseja remover a oferta.", COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);

            strcat(MEGAString, "Casa ID\tLocal\tOfertada ao\tValor da Oferta\n");

			new listitem, string[102];

			for(new houses; houses < row_count; houses++)
			{
			    cache_get_value_name_int(houses, "id", HouseInfo[houses][casa_ID]);
			    cache_get_value_name_int(houses, "ofertada", HouseOffer[houses][ofertada]);
			    cache_get_value_name_int(houses, "valor_oferta", HouseOffer[houses][valor_oferta]);
			    
			    new casaid = HouseInfo[houses][casa_ID];
			
			    if (HouseOffer[casaid][ofertada] == 998)
			    {
					format(string, sizeof string, "Casa %03d\t{00FFFF}%s\t{00BFFF}Governo\t{00AA00}$%s\n", casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]),
					FormatGrana(HouseOffer[houses][valor_oferta])), strcat(MEGAString, string);
				}
				else
				{
					format(string, sizeof string, "Casa %03d\t{00FFFF}%s\t{FF0000}Não ofertada\t{FF0000}Não ofertada\n", casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
					strcat(MEGAString, string);
				}
				
				selectHouse[playerid][listitem] = h;
				listitem ++;
			}
			ShowPlayerDialog(playerid, 42, DIALOG_STYLE_TABLIST_HEADERS, "Ofertar casa", MEGAString, "Ofertar", "Fechar");
		}
	}
	return 1;
}*/

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if (dialogid == 41)
	{
	    if (!response) return SendClientMessage(playerid, -1, "Você fechou o menu de suas casas.");

		new string[98];
		new casaid = selectHouse[playerid][listitem];

		SetPlayerCheckpoint(playerid, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z], 5.0);

		format(string, sizeof string, "<< GPS >> A sua casa %d, localizada em %s, foi marcada no mapa!", casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
		SendClientMessage(playerid, COLOR_NEWS, string);

		CP[playerid] = 0;

	    return true;
	}
	else if (dialogid == 42)
	{
	    new casaid = selectHouse[playerid][listitem],
			string[128];
			
	    if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você selecionou uma casa que não é mais sua!");
	    
	    if (!HouseOffer[casaid][ofertada])
	    {
		    format(string, sizeof(string), "Secretário Isac diz: Você está prestes á vender a casa %d, localizada em %s...", casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
			SendClientMessageInRange(15.0, playerid, string, COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);
			SendClientMessageInRange(15.0, playerid, "... digite o valor que deseja vender a casa, na dialog que apareceu em sua tela!", COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);
			SendClientMessageInRange(15.0, playerid, "... Lembre-se que os móveis ficará ao novo dono, você precisa retira-los se quiser.", COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);

		    ShowPlayerDialog(playerid, 43, DIALOG_STYLE_INPUT, "Ofertar casa", "{FFFFFF}Digite abaixo o valor que pede em sua casa:", "Ofertar", "Fechar");
		}
		else
		{
		    HouseOffer[casaid][ofertada] = -1;
		    HouseOffer[casaid][valor_oferta] = 0;
		
		    new query[78];
			mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `ofertada` = '-1', `valor_oferta` = '0' WHERE `id` = '%d'", casaid);
			mysql_tquery(mySQL_Server, query);
			
			updateHouseStats(casaid);
		}
	}
	else if (dialogid == 43)
	{
	    new casaid = selectHouse[playerid][listitem];
	    if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você selecionou uma casa que não é mais sua!");
	    
	    new valorOferta = strval(inputtext),
			string[83];

		if (valorOferta < 0 && valorOferta > max_money_limit)
		    return SendClientMessage(playerid, COLOR_GREY, "Você ofertou um valor inválido, deve estar entre $1 á $2.000.000.000");

		format(string, sizeof(string), "Secretário Isac diz: Parabéns, você ofertou a casa %d, por $%s", casaid, FormatGrana(valorOferta));
		SendClientMessageInRange(15.0, playerid, string, COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);
		
		HouseOffer[casaid][ofertada] = PlayerInfo[playerid][real_state];
		HouseOffer[casaid][valor_oferta] = valorOferta;
		
		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `ofertada` = '998', `valor_oferta` = '%d' WHERE `id` = '%d'", valorOferta, casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);
		
		return true;
	}
	else if (dialogid == 44)
	{
	    if (!response) return SendClientMessage(playerid, -1, "Você cancelou o contrato de aluguel.");
	    
	    new casaid = selectHouse[playerid][0],
			string[128];
	
		format(string, sizeof(string), "<< Casas >> %s alugou sua casa %d em %s.", PlayerName[playerid], casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
		SendClientMessage(GetPlayerID(HouseInfo[casaid][casa_dono]), COLOR_NEWS, string);
		
		format(string, sizeof(string), "<< Casas >> Você alugou a casa %d em %s, pagamento $%s por Payday.", PlayerName[playerid], casaid,
		GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]), FormatGrana(RentInfo[casaid][valor_aluguel]));
		SendClientMessage(playerid, COLOR_NEWS, string);
		
		strmid(RentInfo[casaid][inquilino], PlayerName[playerid], 0, strlen(PlayerName[playerid]), MAX_PLAYER_NAME);

		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `inquilino` = '%e' WHERE `id` = '%d'", PlayerName[playerid], casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);
		
		return true;
	}
    else if (dialogid == 45)
	{
	    if (!response) return SendClientMessage(playerid, -1, "Você fechou o menu da lotérica."), pc_cmd_loterica(playerid);

		if (!CountHouses(playerid)) return SendClientMessage(playerid, -1, "Você não tem uma casa."), pc_cmd_loterica(playerid);

		new casaid = selectHouse[playerid][listitem],
			string[128];

		if (GetPlayerMoney(playerid) < HouseInfo[casaid][casa_despesas]) return SendClientMessage(playerid, -1, "Você não tem dinheiro suficiente para pagar a casa.");

		if (HouseInfo[casaid][casa_despesas] < 1) return SendClientMessage(playerid, -1, "A casa selecionada não tem despesas á ser paga.");
		
		format(string, sizeof(string), "<< Casas >> Você pagou as despesas de sua casa %d em %s, pagamento: $%s.", PlayerName[playerid],
		GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]), FormatGrana(HouseInfo[casaid][casa_despesas]));
		SendClientMessage(playerid, COLOR_NEWS, string);

		Log::("casas", "%s pagou as despesas da casa %d, pagamento: $%s", PlayerName[playerid], casaid, FormatGrana(HouseInfo[casaid][casa_despesas]));

   		DepositPropertie( playerid, HouseInfo[casaid][casa_despesas]/2);
   		addOrgMoney(7, HouseInfo[casaid][casa_despesas]/2);

	 	GivePlayerMoney(playerid, -HouseInfo[casaid][casa_despesas]);
	 	HouseInfo[casaid][casa_despesas] = 0;

        new query[140];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `despesas` = '0', SET `vencimento` = TIMESTAMPADD(DAY, 15, CURRENT_TIMESTAMP()) WHERE `id` = '%d'", casaid);
		mysql_tquery(mySQL_Server, query);

	    return true;
	}
	
	return 1;
}

CMD:alugar(playerid, params[])
{
    if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /alugar (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: casa");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new string[145]; //, null[25];

	if (!strcmp(params, "casa", true))
	{
	    new casaid = GetPlayerHouse(playerid);
		if (casaid == INVALID_HOUSE_ID) return SendClientMessage(playerid, -1, "Você não está próximo de uma casa.");
		
		if (IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não pode alugar sua própria casa.");

        if (IsHouseInquilino(casaid)) return SendClientMessage(playerid, -1, "A casa já tem um inquilino.");

	    if (!RentInfo[casaid][aluguel]) return SendClientMessage(playerid, -1, "Essa casa não permite ser alugada.");
	    
	    if (GetPlayerMoney(playerid) < RentInfo[casaid][valor_aluguel]) return SendClientMessage(playerid, -1, "Você não tem dinheiro suficiente para alugar essa casa.");

		format(string, sizeof(string), "Você está prestes á alugar a casa %d, localizada em %s\nVocê vai pagar $%s por PayDay ao dono da casa.\n\n",
		casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]), FormatGrana(RentInfo[casaid][valor_aluguel]));
		
		selectHouse[playerid][0] = casaid;

		ShowPlayerDialog(playerid, 44, DIALOG_STYLE_MSGBOX, "Alugar casa", string, "Alugar", "Cancelar");

		return true;
	}

	return 1;
}

CMD:desalugar(playerid, params[])
{
	if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /desalugar (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: casa");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new string[70]; //, null[25];

	if (!strcmp(params, "casa", true))
	{
	    new casaid = GetPlayerHouse(playerid);
		if (casaid != INVALID_HOUSE_ID) return SendClientMessage(playerid, -1, "Você não está próximo de uma casa.");
	
	    if (!IsInquilinoHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não é inquilino dessa casa.");
	
	    format(string, sizeof(string), "<< Casas >> %s desalugou sua casa %d em %s.", PlayerName[playerid], casaid, GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
		SendClientMessage(GetPlayerID(HouseInfo[casaid][casa_dono]), COLOR_NEWS, string);

		format(string, sizeof(string), "<< Casas >> Você desalugou a casa %d em %s, pagamento por Payday, cancelado.", PlayerName[playerid], casaid,
		GetPoint2DZone(HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]));
		SendClientMessage(playerid, COLOR_NEWS, string), server_log("", string);
		
		if (PlayerInfo[playerid][pSpawn] == casaid) PlayerInfo[playerid][pSpawn] = 0;
	
    	strmid(RentInfo[casaid][inquilino], "Ninguem", 0, strlen("Ninguem"), MAX_PLAYER_NAME);

		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `inquilino` = 'Ninguem' WHERE `id` = '%d'", PlayerName[playerid], casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);

		return true;
	}
	return 1;
}

CMD:aluguel(playerid, params[])
{
    if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /aluguel (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: ajuda | permissao | valor | despejar");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new null[25], string[70];

    if (!strcmp(params, "ajuda", true))
    {
		MEGAString[0] = EOS;

		strcat(MEGAString, "{797978}Funcionamento: \n{FFFFFF}Você poderá ter um inquilino em sua casa, você não poderá mais morar nela enquanto tiver alugada.\n\n");
    	
		strcat(MEGAString, "{797978}Permitindo aluguel: \n{FFFFFF}Você usa o comando /aluguel permissao para definir se a casa está para alugar ou não.\n\n");
		
		strcat(MEGAString, "{797978}Valor do aluguel: \n{FFFFFF}Você pode definir um valor de $200 á $1.000 que seu inquilino vai pagar por Payday que ele estiver online.\n\n");
		
		strcat(MEGAString, "{797978}Despejando: \n{FFFFFF}Você poderá despejar o seu inquilino quando quiser!\n");
		//strcat(MEGAString, "        {797978}1. {FFFFFF}O jogador esteve ativo por 1 hora no dia anterior, caso despejar, perderá -50 de reputação Empreendedor.\n");
		//strcat(MEGAString, "        {797978}2. {FFFFFF}O jogador está online no momento, caso despejar, perderá -100 de reputação Empreendedor.\n");

		ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{797978}Ajuda aluguel", MEGAString, "Entendi", "");
		
		return true;
    }
	else if (strfind(params, "permissao", true) != -1)
	{
	    new casaid = GetPlayerHouse(playerid);
		if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não está próximo á uma casa sua.");
	
	    if (IsHouseInquilino(casaid)) return SendClientMessage(playerid, -1, "Você tem um inquilino, despeje-o antes de fazer essa ação.");
	
	    new autorizar_Aluguel;
		if (sscanf(params, "s[25]d", null, autorizar_Aluguel)) return SendClientMessage(playerid, -1, "Modo de uso: /aluguel permissao (Permitir alugar: 1 | Não permitir: 0)");
    	
    	if (autorizar_Aluguel == 1)
			RentInfo[casaid][aluguel] = true;

		else RentInfo[casaid][aluguel] = false;
		
		format(string, sizeof(string), "<< Casas >> %s.", autorizar_Aluguel ? ("Você permitiu o aluguel de sua propriedade.") : ("Você não permitiu o aluguel de sua propriedade."));
		SendClientMessage(playerid, COLOR_NEWS, string);
		
		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `aluguel` = '%d' WHERE `id` = '%d'", autorizar_Aluguel, casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);
		
		return true;
	}
	else if (strfind(params, "valor", true) != -1)
	{
	    new casaid = GetPlayerHouse(playerid);
		if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não está próximo á uma casa sua.");
	
	    if (IsHouseInquilino(casaid)) return SendClientMessage(playerid, -1, "Você tem um inquilino, despeje-o antes de fazer essa ação.");
	
	    new valorAluguel;
		if (sscanf(params, "s[25]d", null, valorAluguel)) return SendClientMessage(playerid, -1, "Modo de uso: /aluguel valor (valor do aluguel | entre $200 á $1.000)");

		if (valorAluguel < 200 && valorAluguel > 1000) return SendClientMessage(playerid, -1, "Você deve definir um valor de $200 á $1.000");

		RentInfo[casaid][valor_aluguel] = valorAluguel;
		
		format(string, sizeof(string), "<< Casas >> Você definiu o valor do aluguel da casa %d para $%s.", casaid, FormatGrana(valorAluguel));
		SendClientMessage(playerid, COLOR_NEWS, string);

		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `valor_aluguel` = '%d' WHERE `id` = '%d'", valorAluguel, casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);

		return true;
	}
	else if (!strcmp(params, "despejar", true))
	{
	    new casaid = GetPlayerHouse(playerid);
		if (!IsOwnerHouse(playerid, casaid)) return SendClientMessage(playerid, -1, "Você não está próximo á uma casa sua.");
	
	    if (!IsHouseInquilino(casaid)) return SendClientMessage(playerid, -1, "Você não tem nenhum inquilino.");
	
	    new valorAluguel;
		if (sscanf(params, "s[25]d", null, valorAluguel)) return SendClientMessage(playerid, -1, "Modo de uso: /aluguel despejar");

		if (valorAluguel < 200 && valorAluguel > 1000) return SendClientMessage(playerid, -1, "Você deve definir um valor de $200 á $1.000");
		
		format(string, sizeof(string), "<< Casas >> Você despejou o inquilino %s de sua casa.", casaid, FormatGrana(valorAluguel));
		SendClientMessage(playerid, COLOR_NEWS, string);
		
		foreach(new idPlayer : Player)
		{
			if (IsInquilinoHouse(idPlayer, casaid))
			{
			    format(string, sizeof(string), "<< Casas >> %s, dono da casa %d, te despejou.", PlayerName[playerid], casaid);
				SendClientMessage(idPlayer, COLOR_NEWS, string);
			}
		}

		strmid(RentInfo[casaid][inquilino], "Ninguem", 0, strlen("Ninguem"), MAX_PLAYER_NAME);
		
		new query[78];
		mysql_format(mySQL_Server, query, sizeof query, "UPDATE `casas` SET `inquilino` = 'Ninguem' WHERE `id` = '%d'", string, casaid);
		mysql_tquery(mySQL_Server, query);
		
		updateHouseStats(casaid);

		return true;
	}
	return 1;
}

stock updateHouseStats(casaid, bool:create = false)
{
    new string[382], pickup_set = 0;

	if (!IsHouseOwner(casaid))
	{
		format(string, sizeof(string),
		"Casa %d\n\
		{FFFFFF}Á venda por: {00AA00}%s%s\n\
		{FFFFFF}Nível necessário: {00FFFF}%d\n\n\
		{FFFFFF}Use {00FFFF}/casa comprar{FFFFFF} para comprá-la",
		casaid, HouseTypeValue(casaid), FormatGrana(HouseInfo[casaid][casa_valor]), HouseInfo[casaid][casa_level]);
		
		pickup_set = 1273;
	}
	else if (IsHouseOwner(casaid) && RentInfo[casaid][aluguel] && IsHouseInquilino(casaid))
	{
		format(string, sizeof(string),
		"{FFA500}ALUGADA\n\n\
		{FFFFFF}Casa %d\n\
		{FFFFFF}Morador: {00AA00}%s\n\
		{FFFFFF}Dono: {00AA00}%s\n\
		{FFFFFF}Designer: {00FFFF}%s\n\n\
		{FFFFFF}Aperte a tecla {00FFFF}ENTER{FFFFFF} para entrar",
		casaid, RentInfo[casaid][inquilino], HouseInfo[casaid][casa_dono], HouseInfo[casaid][casa_designer]);
		
		pickup_set = 19523;
	}
	else if (IsHouseOwner(casaid) && RentInfo[casaid][aluguel] && !IsHouseInquilino(casaid))
	{
	    format(string, sizeof(string),
  		"{FFA500}ALUGA-SE\n\n\
		{FFFFFF}Casa %d\n\
		{FFFFFF}Dono: {00AA00}%s\n\
		{FFFFFF}Aluguel: {00AA00}$%s\n\
		{FFFFFF}Designer: {00FFFF}%s\n\
		{FFFFFF}Use {00FFFF}/alugar casa {FFFFFF}para alugar\n\n\
		{FFFFFF}Aperte a tecla {00FFFF}ENTER{FFFFFF} para entrar",
		casaid, HouseInfo[casaid][casa_dono], FormatGrana(RentInfo[casaid][valor_aluguel]), HouseInfo[casaid][casa_designer]);
		
		pickup_set = 19523;
	}
	else
	{
	    format(string, sizeof(string),
		"Casa %d\n\
		{FFFFFF}Dono: {00AA00}%s\n\
		{FFFFFF}Designer: {00FFFF}%s\n\
		{FFFFFF}Use {00FFFF}/alugar casa {FFFFFF}para alugar\n\n\
		{FFFFFF}Aperte a tecla {00FFFF}ENTER{FFFFFF} para entrar",
		casaid, HouseInfo[casaid][casa_dono], HouseInfo[casaid][casa_designer]);

		pickup_set = 19522;
	}

	if (create)
	{
	    HouseInfo[casaid][pickup_saida] = CreateDynamicPickup(1318, 23, HouseInfo[casaid][saida_x], HouseInfo[casaid][saida_y], HouseInfo[casaid][saida_z], HouseInfo[casaid][casa_world]);

       	HouseInfo[casaid][pickup_entrada] = CreateDynamicPickup(pickup_set, 23, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]);

       	HouseInfo[casaid][casa_label] = CreateDynamic3DTextLabel(string, 0xFFFFFFFF, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z] + 0.5, 13.0);
	}
	else
	{
		UpdateDynamic3DTextLabelText(HouseInfo[casaid][casa_label], 0xFFFFFFFF, string);

		DestroyDynamicPickup(HouseInfo[casaid][pickup_entrada]);
		HouseInfo[casaid][pickup_entrada] = CreateDynamicPickup(pickup_set, 23, HouseInfo[casaid][entrada_x], HouseInfo[casaid][entrada_y], HouseInfo[casaid][entrada_z]);
	}
}

stock PlayerIsUltimoLogin(namePlayer[])
{
	new file[75];
    format(file, sizeof file, Pasta_Contas, namePlayer);

	return DOF2_GetString(file, "LU");
}

stock selectHouseDespesas(playerid)
{
    new string[128], select_prop;

	strcat(MEGAString, "ID da Casa\tDespesas\tInquilino/Último Login\tVencimento\n");

	foreach(new casas : House)
	{
	    if (IsOwnerHouse(playerid, casas))
		{
	        selectHouse[playerid][select_prop] = casas;

			format(string, sizeof string, "{9C9C9C}%03d em %s\t{00AA00}$%s\t{FFF000}%s {9C9C9C}%s\t{FFFFFF}%d dias\n", casas, GetPoint2DZone(HouseInfo[casas][entrada_x], HouseInfo[casas][entrada_y], HouseInfo[casas][entrada_z]),
			FormatGrana(HouseInfo[casas][casa_despesas]), RentInfo[casas][inquilino], PlayerIsUltimoLogin(RentInfo[casas][inquilino]), GetHouseDaysDate(casas));
			strcat(MEGAString, string);

	    	select_prop ++;
		}
	}
	ShowPlayerDialog(playerid, 45, DIALOG_STYLE_TABLIST_HEADERS, "Pagar suas contas", MEGAString, "Pagar", "Voltar");
}

stock GetHouseDaysDate(casaid)
{
	new sql_query[200];

	mysql_format(mySQL_Server, sql_query, sizeof sql_query, "SELECT UNIX_TIMESTAMP(`vencimento`) FROM `casas` WHERE `id` = '%d'", HouseInfo[casaid][casa_ID]);
	new Cache:p_result = mysql_query(mySQL_Server, sql_query);

    new unix_date, row_count, int_dest;

    cache_get_row_count(row_count);

	if (row_count)
	{
	    cache_get_value_index_int(0, 0, int_dest);
		unix_date = (int_dest - gettime()) / 86400;
	}

	cache_delete(p_result);

	if (unix_date < 0) return false;

	return unix_date;
}

// Conversao

stock convert_Houses()
{
	new files[50];
	new idx = 0;
	new gstring[256];
	new query[480];

	while (idx < sizeof(HouseInfo))
	{
	    Iter_Add(House, idx);
	
	    format(files, sizeof files, Pasta_Casas, idx);

		if (!DOF2_FileExists(files))
		{
		    DOF2_CreateFile(files);
		}
		
		HouseInfo[idx][entrada_x] = DOF2_GetFloat(files, "hEntx");
		HouseInfo[idx][entrada_y] = DOF2_GetFloat(files, "hEnty");
		HouseInfo[idx][entrada_z] = DOF2_GetFloat(files, "hEntz");

		HouseInfo[idx][saida_x] = DOF2_GetFloat(files, "hExitx");
		HouseInfo[idx][saida_y] = DOF2_GetFloat(files, "hExity");
		HouseInfo[idx][saida_z] = DOF2_GetFloat(files, "hExitz");

		strmid(HouseInfo[idx][casa_dono], DOF2_GetString(files, "Dono"), 0 ,strlen(DOF2_GetString(files, "Dono")), 255);
		strmid(HouseInfo[idx][casa_designer], DOF2_GetString(files, "Design"), 0 ,strlen(DOF2_GetString(files, "Design")), 255);

		HouseInfo[idx][casa_valor] = DOF2_GetInt(files, "Valor");
		HouseInfo[idx][casa_interior] = DOF2_GetInt(files, "Interior");
		HouseInfo[idx][casa_fechadura] = DOF2_GetBool(files, "Lock");
		HouseInfo[idx][casa_despesas] = DOF2_GetInt(files, "Despesas");
		HouseInfo[idx][casa_world] = idx;

		HouseInfo[idx][pickup_saida] = CreateDynamicPickup(1318, 23, HouseInfo[idx][saida_x], HouseInfo[idx][saida_y], HouseInfo[idx][saida_z], idx);

       	HouseInfo[idx][pickup_entrada] = CreateDynamicPickup(1273, 23, HouseInfo[idx][entrada_x], HouseInfo[idx][entrada_y], HouseInfo[idx][entrada_z]);

		HouseInfo[idx][casa_label] = CreateDynamic3DTextLabel(gstring, COLOR_AZULBB, HouseInfo[idx][entrada_x], HouseInfo[idx][entrada_y], HouseInfo[idx][entrada_z] + 0.5, 13.0);

		mysql_format(mySQL_Server, query, sizeof(query),
		"INSERT INTO `casas` (`id`, `dono`, `entrada_x`, `entrada_y`, `entrada_z`, `saida_x`, `saida_y`, `saida_z`, `valor`, `interior`, `world`, `fechadura`, `despesas`, `designer`, `vencimento`) \
		VALUE ('%d', '%e', '%f', '%f', '%f', '%f', '%f', '%f', '%d', '%d', '%d', '%d', '%e', '%e', TIMESTAMPADD(DAY, 10, CURRENT_TIMESTAMP()))",
		idx, HouseInfo[idx][casa_dono], HouseInfo[idx][entrada_x], HouseInfo[idx][entrada_y], HouseInfo[idx][entrada_z], HouseInfo[idx][saida_x], HouseInfo[idx][saida_y], HouseInfo[idx][saida_z], HouseInfo[idx][casa_valor],
		HouseInfo[idx][casa_interior], HouseInfo[idx][casa_world], HouseInfo[idx][casa_fechadura], HouseInfo[idx][casa_despesas], HouseInfo[idx][casa_designer]), mysql_tquery(mySQL_Server, query);

		idx++;
	}
	return idx;
}

