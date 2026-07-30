stock playerResetTrade(playerid)
{
	playerTrade[playerid][p_trade_playerid] = INVALID_PLAYER_ID;
	playerTrade[playerid][p_trade_ready]    = 0;
	playerTrade[playerid][p_trade_money]    = 0;
	playerTrade[playerid][p_trade_ouros]    = 0;
	playerTrade[playerid][p_trade_cash]     = 0;

	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    playerTradeItens[playerid][index][p_trade_valid] 	 = 0;
	    playerTradeItens[playerid][index][p_trade_type]      = TRADE_TYPE_INVALID;
	    playerTradeItens[playerid][index][p_trade_unique_id] = INVALID_UNIQUE_ID;
	}
}

stock playerShowTrade(playerid, withplayerid)
{
	// resetar playerid
    playerResetTrade(playerid);

    // resetar outro jogador
    playerResetTrade(withplayerid);

    playerTrade[playerid][p_trade_playerid] = withplayerid;
    playerTrade[withplayerid][p_trade_playerid] = playerid;

    hideInventory(playerid, .cancelselect = 0);
    hideInventory(withplayerid, .cancelselect = 0);

	playerShowTradeTextdraws(playerid);
	playerShowTradeTextdraws(withplayerid);

    playerUpdateTradeTextdraws(playerid);
    playerUpdateTradeTextdraws(withplayerid);

    SetPVarInt(playerid, "p_intrade", 1);
    SetPVarInt(withplayerid, "p_intrade", 1);

    // Nick
    PlayerTextDrawSetString(playerid, playerTradeText[4], PlayerName[withplayerid]);
    PlayerTextDrawSetString(withplayerid, playerTradeText[4], PlayerName[playerid]);
}

stock playerAddTradeItem(playerid, type, uniqueid)
{
	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    if (playerTradeItens[playerid][index][p_trade_type] == type && playerTradeItens[playerid][index][p_trade_unique_id] == uniqueid)
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você está tentando adicionar algo que já está na lista.");

        if (GetPVarInt(playerid, "p_intrade") == 0)
			return SendClientMessage(playerid, COLOR_LIGHTRED, "A negociação foi cancelada!");

	    if (playerTradeItens[playerid][index][p_trade_valid]) continue;

	    playerTradeItens[playerid][index][p_trade_valid] 	 = 1;
	    playerTradeItens[playerid][index][p_trade_type]      = type;
	    playerTradeItens[playerid][index][p_trade_unique_id] = uniqueid;

    	playerUpdateTradeTextdraws(playerid);
    	playerUpdateTradeTextdraws(playerTrade[playerid][p_trade_playerid]);

	    return 1;
	}

	return 0;
}

stock playerResetTradeItens(playerid)
{
	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    playerTradeItens[playerid][index][p_trade_valid] 	 = 0;
	    playerTradeItens[playerid][index][p_trade_type]      = TRADE_TYPE_INVALID;
	    playerTradeItens[playerid][index][p_trade_unique_id] = INVALID_UNIQUE_ID;
	}

   	if (playerTrade[playerTrade[playerid][p_trade_playerid]][p_trade_ready])
   	{
   	    playerTrade[playerTrade[playerid][p_trade_playerid]][p_trade_ready] = 0;

   	    SendClientMessage(playerTrade[playerid][p_trade_playerid], COLOR_GREY, "Houve uma alteração nos valores, você deve confirmar novamente.");
   	}

   	playerUpdateTradeTextdraws(playerid);
   	playerUpdateTradeTextdraws(playerTrade[playerid][p_trade_playerid]);
}

stock playerCancelTrade(playerid)
{
	if (GetPVarInt(playerid, "p_intrade") == 0)
	    return 0;

    playerHideTradeTextdraws(playerid);

    playerHideTradeTextdraws(playerTrade[playerid][p_trade_playerid]);

	SendClientMessage(playerid, COLOR_LIGHTRED, "* A negociação foi cancelada.");
	SendClientMessage(playerTrade[playerid][p_trade_playerid], COLOR_LIGHTRED, "* A negociação foi cancelada.");

    return 1;
}

stock playerListInventoryItens(playerid)
{
  	MEGAString[0] = EOS;

    new string_add[128];

    strcat(MEGAString, "Nome do item\tQuantidade\n");

    for (new item; item < MAX_ITENS_INVENTARIO; item++) {

		if (InventarioInfo[playerid][item][item_valid]) {

			format(string_add, sizeof (string_add), "%s\t%d\n", InventarioInfo[playerid][item][item_nome], InventarioInfo[playerid][item][item_quantia]);
   		} else {

			format(string_add, sizeof (string_add), "{AAAAAA}Nenhum\n");
   		}
     	strcat(MEGAString, string_add);
	}

	ShowPlayerDialog(playerid, 11000, DIALOG_STYLE_TABLIST_HEADERS, " Escolha um item para guardar na caixa", MEGAString, "Adicionar", "Cancelar");

	return 1;
}

stock playerListVehicles(playerid)
{
	new string[95];
	MEGAString [0] = EOS;
	strcat(MEGAString, "ID Carro\tPlaca\n");

	for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

	    if (PlayerConce[playerid][carro][conce_valid]) {

	       	format(string, sizeof string, "%02d %s\t%s\n", carro, getVehicleName(PlayerConce[playerid][carro][conce_vid]), PlayerConce[playerid][carro][conce_placa]);
			strcat(MEGAString, string);
	    } else {
	        strcat(MEGAString, "{AAAAAA}Vazio\n");
	    }
	}
	ShowPlayerDialog(playerid, 12007, DIALOG_STYLE_TABLIST_HEADERS, "Escolha uma das opções", MEGAString, "Localizar", "Fechar");
}

stock playerShowTradeDialog(playerid)
{
	ShowPlayerDialog(playerid, 12000, DIALOG_STYLE_LIST, "Selecione uma das opções", "Adicionar item do inventário\nAdicionar casas\nAdicionar fazendas\nAdicionar propriedades\nAdicionar veículos", "Selecionar", "Fechar");
}

stock playerUpdateTradeTextdraws(playerid)
{
	new string[155];

	new wplayerid = playerTrade[playerid][p_trade_playerid];

	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    new wuniqueid = playerTradeItens[wplayerid][index][p_trade_unique_id];
	    new puniqueid = playerTradeItens[playerid][index][p_trade_unique_id];

	    if (playerTradeItens[playerid][index][p_trade_valid]) {
	        PlayerTextDrawSetPreviewModel(playerid, playerTradeText[index + 5], playerGetTradeModel(playerid, index));

            if (playerTradeItens[playerid][index][p_trade_valid] && playerTradeItens[playerid][index][p_trade_type] == TRADE_TYPE_ITEM) {
				PlayerTextDrawSetPreviewVehCol(playerid, playerTradeText[index + 5], InventarioInfo[playerid][puniqueid][item_cor1], InventarioInfo[playerid][puniqueid][item_cor2]);
			}

			PlayerTextDrawShow(playerid, playerTradeText[index + 5]);
		} else {
	        PlayerTextDrawHide(playerid, playerTradeText[index + 5]);
		}
	    if (playerTradeItens[wplayerid][index][p_trade_valid]) {
            PlayerTextDrawSetPreviewModel(playerid, playerTradeText[index + 9], playerGetTradeModel(wplayerid, index));

            if (playerTradeItens[wplayerid][index][p_trade_valid] && playerTradeItens[wplayerid][index][p_trade_type] == TRADE_TYPE_ITEM) {
				PlayerTextDrawSetPreviewVehCol(playerid, playerTradeText[index + 9], InventarioInfo[wplayerid][wuniqueid][item_cor1], InventarioInfo[wplayerid][wuniqueid][item_cor2]);
			}
			PlayerTextDrawShow(playerid, playerTradeText[index + 9]);
     	} else {
	        PlayerTextDrawHide(playerid, playerTradeText[index + 9]);
      	}
	}

	// Custo dos itens
	format(string, sizeof string, "~r~Atencao: ~w~$%s / Cash %s / Ouros %s", FormatGrana(playerTrade[playerid][p_trade_money]), FormatGrana(playerTrade[playerid][p_trade_cash]), FormatGrana(playerTrade[playerid][p_trade_ouros]));
    PlayerTextDrawSetString(playerid, playerTradeText[17], string);

	format(string, sizeof string, "~r~Atencao: ~w~$%s / Cash %s / Ouros %s", FormatGrana(playerTrade[wplayerid][p_trade_money]), FormatGrana(playerTrade[wplayerid][p_trade_cash]), FormatGrana(playerTrade[wplayerid][p_trade_ouros]));
    PlayerTextDrawSetString(playerid, playerTradeText[18], string);

	// Nome dos itens
	format(string, sizeof string, "%s~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~%s", playerGetTradeName(playerid, 0), playerGetTradeName(playerid, 2));
	PlayerTextDrawSetString(playerid, playerTradeText[13], string);

	format(string, sizeof string, "%s~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~%s", playerGetTradeName(playerid, 1), playerGetTradeName(playerid, 3));
	PlayerTextDrawSetString(playerid, playerTradeText[14], string);

	format(string, sizeof string, "%s~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~%s", playerGetTradeName(wplayerid, 0), playerGetTradeName(wplayerid, 2));
	PlayerTextDrawSetString(playerid, playerTradeText[15], string);

	format(string, sizeof string, "%s~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~~n~%s", playerGetTradeName(wplayerid, 1), playerGetTradeName(wplayerid, 3));
	PlayerTextDrawSetString(playerid, playerTradeText[16], string);

	// Aguardando / Pronto
	if (playerTrade[playerid][p_trade_ready])
	{
	    PlayerTextDrawColor(playerid,playerTradeText[0], 336860415), PlayerTextDrawShow(playerid, playerTradeText[0]);
	    PlayerTextDrawColor(playerid,playerTradeText[1], 842150655), PlayerTextDrawShow(playerid, playerTradeText[1]);
	    PlayerTextDrawSetString(playerid, playerTradeText[1], "PRONTO");
	} else {
	    PlayerTextDrawColor(playerid,playerTradeText[0], 505290495), PlayerTextDrawShow(playerid, playerTradeText[0]);
	    PlayerTextDrawColor(playerid,playerTradeText[1], -106), PlayerTextDrawShow(playerid, playerTradeText[1]);
	    PlayerTextDrawSetString(playerid, playerTradeText[1], "FINALIZAR");
	}

	if (playerTrade[wplayerid][p_trade_ready])
	{
	    PlayerTextDrawColor(playerid,playerTradeText[2], 336860415), PlayerTextDrawShow(playerid, playerTradeText[2]);
	    PlayerTextDrawColor(playerid,playerTradeText[3], 842150655), PlayerTextDrawShow(playerid, playerTradeText[3]);
	    PlayerTextDrawSetString(playerid, playerTradeText[3], "PRONTO");
	} else {
	    PlayerTextDrawColor(playerid,playerTradeText[2], 505290495), PlayerTextDrawShow(playerid, playerTradeText[2]);
	    PlayerTextDrawColor(playerid,playerTradeText[3], -106), PlayerTextDrawShow(playerid, playerTradeText[3]);
	    PlayerTextDrawSetString(playerid, playerTradeText[3], "Adicionando...");
	}
}

stock playerCheckValues(playerid)
{
	new wplayerid = playerTrade[playerid][p_trade_playerid];

	if (GetPlayerMoney(playerid) < playerTrade[wplayerid][p_trade_money])
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não tem a quantidade de dinheiro necessária."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não tem a quantidade de dinheiro necessária."), 0;

	if (PlayerInfo[playerid][pOuros] < playerTrade[wplayerid][p_trade_ouros])
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não tem a quantidade de ouros necessária."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não tem a quantidade de ouros necessária."), 0;

	if (PlayerInfo[playerid][pCashVip] < playerTrade[wplayerid][p_trade_cash])
	    return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não tem a quantidade de cash necessária."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não tem a quantidade de cash necessária."), 0;

	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    if (!playerTradeItens[wplayerid][index][p_trade_valid]) continue;

	    switch (playerTradeItens[wplayerid][index][p_trade_type])
	    {
			case TRADE_TYPE_HOUSE:
			{
			    if (!CheckLimitHouses(playerid))
	    			return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não pode ter mais casas."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não pode ter mais casas."), 0;
			}
			case TRADE_TYPE_FAZENDA:
			{
				if (!Fazenda_CheckLimit(playerid) || !PlayerInfo[playerid][pVIP]) {
	    			return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não pode ter mais fazendas ou não é VIP."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não pode ter mais fazendas."), 0;
				}
			}
			case TRADE_TYPE_PROPRIEDADE:
			{
			    if (!CheckLimitProps(playerid))
	    			return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não pode ter mais propriedades."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não pode ter mais propriedades."), 0;
			}
			case TRADE_TYPE_VEICULOS:
			{
			    if (!checkPlayerLimitVeh(playerid))
			        return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não pode ter mais veiculos."), SendClientMessage(wplayerid, COLOR_LIGHTRED, "O jogador não pode ter mais veiculos."), 0;
			}
	    }
	}

	return 1;
}

stock playerGiveTradeItens(playerid)
{
    new wplayerid = playerTrade[playerid][p_trade_playerid];

    new log_string[255];

    MEGAString[0] = EOS;

    strcat(MEGAString, "{FFFFFF}* A negociação foi finalizada, veja abaixo o que foi negociado:\n\n");

    strcat(MEGAString, "{00AAFF}Itens recebidos:{FFFFFF}\n");

    format(log_string, sizeof log_string, "%s > %s:", PlayerName[wplayerid], PlayerName[playerid]);

	for(new index; index < MAX_PLAYER_TRADE_ITENS; index++)
	{
	    if (!playerTradeItens[wplayerid][index][p_trade_valid]) continue;

		new id = playerTradeItens[wplayerid][index][p_trade_unique_id];
	    switch (playerTradeItens[wplayerid][index][p_trade_type])
	    {
			case TRADE_TYPE_ITEM:
			{
				format(log_string, sizeof log_string, "%s %s(%d),", log_string, InventarioInfo[wplayerid][id][item_nome], InventarioInfo[wplayerid][id][item_quantia]);

			    format(MEGAString, 550, "%s%d Unid. de %s\n", MEGAString, InventarioInfo[wplayerid][id][item_quantia], InventarioInfo[wplayerid][id][item_nome]);
				// setar item para o jogador
			    givePlayerItem(playerid, InventarioInfo[wplayerid][id][item_type], InventarioInfo[wplayerid][id][item_model], InventarioInfo[wplayerid][id][item_quantia], InventarioInfo[wplayerid][id][item_nome], InventarioInfo[wplayerid][id][item_cor1], InventarioInfo[wplayerid][id][item_cor2]);
			    // resetar item do outro
			    resetItem(wplayerid, id);
			}
			case TRADE_TYPE_HOUSE:
			{
			    if (!CheckLimitHouses(playerid)) continue;

			    format(log_string, sizeof log_string, "%s Casa ID: %d,", log_string, id);

			    format(MEGAString, 550, "%sCasa ID: %d\n", MEGAString, id);

			    if (PlayerInfo[wplayerid][pSpawn] == id) PlayerInfo[wplayerid][pSpawn] = 0;

			    format(HouseInfo[id][casa_dono], 24, PlayerName[playerid]);

			    updateHouseStats(id);
			}
			case TRADE_TYPE_FAZENDA:
			{
			    if (!Fazenda_CheckLimit(playerid)) continue;

			    format(log_string, sizeof log_string, "%s Fazenda ID: %d,", log_string, id);

			    format(MEGAString, 550, "%sFazenda ID: %d\n", MEGAString, id);

                Fazenda_SetOwner(id, PlayerName[playerid]);
			}
			case TRADE_TYPE_PROPRIEDADE:
			{
			    if (!CheckLimitProps(playerid)) continue;

			    format(log_string, sizeof log_string, "%s Prop ID: %d,", log_string, id);

			    format(MEGAString, 550, "%sPropriedade ID: %d\n", MEGAString, id);

			    SetPropertyOwner( id, PlayerName[playerid] );

		        atualizarPropText( id );
		        savePropertie( id );
		    }
			case TRADE_TYPE_VEICULOS:
			{
			    if (!checkPlayerLimitVeh(playerid)) continue;

			    format(log_string, sizeof log_string, "%s %s: %d,", log_string, getVehicleName(PlayerConce[wplayerid][id][conce_vid]));

			    format(MEGAString, 550, "%sVeiculo %s\n", MEGAString, getVehicleName(PlayerConce[wplayerid][id][conce_vid]));

			    SellPlayerCar(wplayerid, playerid, id);

				UpdateVehiclePlateInfo(PlayerConce[playerid][id][conce_placa], PlayerName[playerid]);
			}
		}
	}

	GivePlayerMoney(playerid, - playerTrade[wplayerid][p_trade_money]);
	PlayerInfo[playerid][pOuros] -= playerTrade[wplayerid][p_trade_ouros];
	PlayerInfo[playerid][pCashVip] -= playerTrade[wplayerid][p_trade_cash];

	GivePlayerMoney(playerid, playerTrade[playerid][p_trade_money]);
	PlayerInfo[playerid][pOuros] += playerTrade[playerid][p_trade_ouros];
	PlayerInfo[playerid][pCashVip] += playerTrade[playerid][p_trade_cash];

	saveInventory(playerid), saveInventory(wplayerid), OnPlayerSave(playerid), OnPlayerSave(wplayerid);

	format(log_string, sizeof log_string, "%s (Cash: +%d, Grana: +%d, Ouros: +%d)", log_string, playerTrade[playerid][p_trade_cash], playerTrade[playerid][p_trade_money], playerTrade[playerid][p_trade_ouros]);

	server_log("negociar", log_string);

    strcat(MEGAString, "\n{00AAFF}Valores cobrados:\n");

    format(MEGAString, 550, "%sDinheiro: -$%s\n", MEGAString, FormatGrana(playerTrade[wplayerid][p_trade_money]));
    format(MEGAString, 550, "%sOuros: -%s\n", MEGAString, FormatGrana(playerTrade[wplayerid][p_trade_ouros]));
    format(MEGAString, 550, "%sCash: -%s\n", MEGAString, FormatGrana(playerTrade[wplayerid][p_trade_cash]));

    strcat(MEGAString, "\n{00AAFF}Valores recebidos:\n");

    format(MEGAString, 550, "%sDinheiro: +$%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_money]));
    format(MEGAString, 550, "%sOuros: +%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_ouros]));
    format(MEGAString, 550, "%sCash: +%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_cash]));

    ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, " ", MEGAString, "Ok", "");
}

stock playerFinalizarTrade(playerid, wplayerid)
{
	if (!playerCheckValues(playerid) || !playerCheckValues(wplayerid))
	    return 0;

    playerGiveTradeItens(playerid);

    playerGiveTradeItens(wplayerid);

    playerHideTradeTextdraws(playerid);

    playerHideTradeTextdraws(wplayerid);

	return 1;
}

stock playerGetTradeModel(playerid, index)
{
	new uniqueid = playerTradeItens[playerid][index][p_trade_unique_id];

	switch (playerTradeItens[playerid][index][p_trade_type])
	{
		case TRADE_TYPE_ITEM:{
		    if (InventarioInfo[playerid][uniqueid][item_type] == ITEM_TYPE_WEAPON) return GetWeaponModel(InventarioInfo[playerid][uniqueid][item_model]);
  			return InventarioInfo[playerid][uniqueid][item_model];
		}
		case TRADE_TYPE_HOUSE:       return 1273;
		case TRADE_TYPE_FAZENDA:     return 1272;
		case TRADE_TYPE_PROPRIEDADE: return 19522;
		case TRADE_TYPE_VEICULOS:    return PlayerConce[playerid][uniqueid][conce_model];
	}
	return 999;
}

stock playerGetTradeName(playerid, index)
{
	new uniqueid = playerTradeItens[playerid][index][p_trade_unique_id];
	new modelname[45] = "_";

	switch (playerTradeItens[playerid][index][p_trade_type])
	{
		case TRADE_TYPE_ITEM:        format(modelname, sizeof modelname, "%s(%d)", InventarioInfo[playerid][uniqueid][item_nome], InventarioInfo[playerid][uniqueid][item_quantia]);
		case TRADE_TYPE_HOUSE:       format(modelname, sizeof modelname, "Casa ID: %d", uniqueid);
		case TRADE_TYPE_FAZENDA:     format(modelname, sizeof modelname, "Fazenda ID: %d", uniqueid);
		case TRADE_TYPE_PROPRIEDADE: format(modelname, sizeof modelname, "Propriedade ID: %d", uniqueid);
		case TRADE_TYPE_VEICULOS: 	 format(modelname, sizeof modelname, "Veiculo %s", getVehicleName(PlayerConce[playerid][uniqueid][conce_vid]));
	}
	return modelname;
}

stock playerShowTradeTextdraws(playerid)
{
	for(new index; index < sizeof playerTradeText; index++)
	{
		PlayerTextDrawShow(playerid, playerTradeText[index]);

		if (index < sizeof serverTradeText)
		{
		    TextDrawShowForPlayer(playerid, serverTradeText[index]);
		}
	}
	SelectTextDraw(playerid, 0x00AAFFAA);
}

stock playerHideTradeTextdraws(playerid)
{
	if (GetPVarInt(playerid, "p_intrade") == 0)
	    return 0;

	for(new index; index < sizeof playerTradeText; index++)
	{
		PlayerTextDrawHide(playerid, playerTradeText[index]);

		if (index < sizeof serverTradeText)
		{
		    TextDrawHideForPlayer(playerid, serverTradeText[index]);
		}
	}
	CancelSelectTextDraw(playerid);

	DeletePVar(playerid, "p_intrade");

	return 1;
}

public OnPlayerClickTextDraw(playerid, Text:clickedid) {

    if (GetPVarInt(playerid, "p_intrade"))
    {
		if (clickedid == serverTradeText[5] || clickedid == Text:INVALID_TEXT_DRAW)
		{
		    playerCancelTrade(playerid);

		    return 1;
		}
		else if (clickedid == serverTradeText[3])
		{
		    if (playerTrade[playerid][p_trade_ready])
		        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode modificar enquanto estiver pronto para a troca.");

		    playerShowTradeDialog(playerid);

		    return 1;
		}
		else if (clickedid == serverTradeText[4])
		{
		    if (playerTrade[playerid][p_trade_ready])
		        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode modificar enquanto estiver pronto para a troca.");

		    playerResetTradeItens(playerid);

		    return 1;
		}
		else if (clickedid == serverTradeText[6])
		{
		    if (playerTrade[playerid][p_trade_ready])
		        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode modificar enquanto estiver pronto para a troca.");

		    MEGAString[0] = EOS;

		    format(MEGAString, 256, "Tipo\tQuantia\nDinheiro\t%s\n", FormatGrana(playerTrade[playerid][p_trade_money]));
		    format(MEGAString, 256, "%sCash\t%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_cash]));
		    format(MEGAString, 256, "%sOuros\t%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_ouros]));

		    ShowPlayerDialog(playerid, 12005, DIALOG_STYLE_TABLIST_HEADERS, "Selecione o que deseja modificar", MEGAString, "Selecionar", "Fechar");

		    return 1;
		}
	}

	#if defined nOnPlayerClickTextDraw
	    nOnPlayerClickTextDraw(playerid, clickedid);
	#endif
    return 1;
}
#if defined _ALS_OnPlayerClickTextDraw
	#undef OnPlayerClickTextDraw
#else
	#define _ALS_OnPlayerClickTextDraw
#endif
#define OnPlayerClickTextDraw nOnPlayerClickTextDraw
#if defined nOnPlayerClickTextDraw
	forward nOnPlayerClickTextDraw(playerid, Text:clickedid);
#endif

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    if (GetPVarInt(playerid, "p_intrade"))
    {
		if (playertextid == playerTradeText[0])
		{
		    playerTrade[playerid][p_trade_ready] = playerTrade[playerid][p_trade_ready] ? (0) : (1);

		    if (playerTrade[playerid][p_trade_ready] && playerTrade[playerTrade[playerid][p_trade_playerid]][p_trade_ready])
		    {
		        if (!playerFinalizarTrade(playerid, playerTrade[playerid][p_trade_playerid]))
		        {
		            playerTrade[playerid][p_trade_ready] = 0;
		        }
		        return 1;
		    }

		    playerUpdateTradeTextdraws(playerid);

		    playerUpdateTradeTextdraws(playerTrade[playerid][p_trade_playerid]);

		    return 1;
		}
	}
	#if defined nOnPlayerClickPlayerTextDraw
	    nOnPlayerClickPlayerTextDraw(playerid, playertextid);
	#endif
    return 1;
}
#if defined _ALS_OnPlayerClickPlayerTD
	#undef OnPlayerClickPlayerTextDraw
#else
	#define _ALS_OnPlayerClickPlayerTD
#endif
#define OnPlayerClickPlayerTextDraw nOnPlayerClickPlayerTextDraw
#if defined nOnPlayerClickPlayerTextDraw
	forward nOnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid);
#endif

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if (dialogid == 11000)
	{
	    if (response) {
	        if (InventarioInfo[playerid][listitem][item_valid])
	        {
	            playerAddTradeItem(playerid, TRADE_TYPE_ITEM, listitem);
	        } else {
	            SendClientMessage(playerid, COLOR_LIGHTRED, "* Você selecionou um item inválido.");
	            playerListInventoryItens(playerid);
	        }
	    }
	}
	else if (dialogid == 12007)
	{
	    if (response) {
	        if (PlayerConce[playerid][listitem][conce_valid])
	        {
	            playerAddTradeItem(playerid, TRADE_TYPE_VEICULOS, listitem);
	        } else {
	            SendClientMessage(playerid, COLOR_LIGHTRED, "* Você selecionou um veículo inválido.");
	            playerListVehicles(playerid);
	        }
	    }
	}
	else if (dialogid == 12000)
	{
	    if (response) {
	        switch (listitem)
	        {
	            case 0: playerListInventoryItens( playerid );
	            case 1: ShowPlayerDialog(playerid, 12001, DIALOG_STYLE_INPUT, " ", "Digite o ID da casa que deseja negociar:", "Adicionar", "Voltar");
	            case 2: ShowPlayerDialog(playerid, 12002, DIALOG_STYLE_INPUT, " ", "Digite o ID da fazenda que deseja negociar:", "Adicionar", "Voltar");
	            case 3: ShowPlayerDialog(playerid, 12003, DIALOG_STYLE_INPUT, " ", "Digite o ID da propriedade que deseja negociar:", "Adicionar", "Voltar");
	            case 4: playerListVehicles(playerid);
	        }
	    }
	}
	else if (dialogid == 12001)
	{
	    if (response) {
	        new houseid = strval(inputtext);

	        if (IsOwnerHouse(playerid, houseid))
	        {
	            playerAddTradeItem(playerid, TRADE_TYPE_HOUSE, houseid);
	        } else {
	            SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é dono dessa residência.");
	        }
	    } else {
	        playerShowTradeDialog(playerid);
	    }
	}
	else if (dialogid == 12002)
	{
	    if (response) {
	        new fazendaid = strval(inputtext);

	        if (Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	        {
	            playerAddTradeItem(playerid, TRADE_TYPE_FAZENDA, fazendaid);
	        } else {
	            SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é dono dessa fazenda.");
	        }
	    } else {
	        playerShowTradeDialog(playerid);
	    }
	}
	else if (dialogid == 12003)
	{
	    if (response) {
	        new propid = strval(inputtext);

	        if (IsPlayerOwnerPropertie(playerid, propid))
	        {
	            playerAddTradeItem(playerid, TRADE_TYPE_PROPRIEDADE, propid);
	        } else {
	            SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é dono dessa propriedade.");
	        }
	    } else {
	        playerShowTradeDialog(playerid);
	    }
	}
	else if (dialogid == 12005)
	{
	    if (!response)
	        return 1;

		switch (listitem)
		{
		    case 0:
		    {
		        SetPVarInt(playerid, "p_trade_type", 1);
		        ShowPlayerDialog(playerid, 12006, DIALOG_STYLE_INPUT, " ", "Digite a quantidade de dinheiro que você está pedindo:", "Definir", "Cancelar");
		    }
		    case 1:
		    {
		        SetPVarInt(playerid, "p_trade_type", 2);
		        ShowPlayerDialog(playerid, 12006, DIALOG_STYLE_INPUT, " ", "Digite a quantidade de cash que você está pedindo:", "Definir", "Cancelar");
		    }
		    case 2:
		    {
		        SetPVarInt(playerid, "p_trade_type", 3);
		        ShowPlayerDialog(playerid, 12006, DIALOG_STYLE_INPUT, " ", "Digite a quantidade de ouros que você está pedindo:", "Definir", "Cancelar");
		    }
		}
		return 1;
	}
	else if (dialogid == 12006)
	{
	    if (!response)
	        return 1;

        if (GetPVarInt(playerid, "p_intrade") == 0) return SendClientMessage(playerid, COLOR_LIGHTRED, "A negociação foi cancelada!");

		new value = strval(inputtext);

		if (value < 0)
		    return SendClientMessage(playerid, COLOR_GREY, "Valor inválido.");

		switch (GetPVarInt(playerid, "p_trade_type"))
		{
		    case 1:
		    {
		        playerTrade[playerid][p_trade_money] = value;
		    }
		    case 2:
		    {
		        playerTrade[playerid][p_trade_cash] = value;
		    }
		    case 3:
		    {
          		playerTrade[playerid][p_trade_ouros] = value;
  			}
		}
	    MEGAString[0] = EOS;

	    format(MEGAString, 256, "Tipo\tQuantia\nDinheiro\t%s\n", FormatGrana(playerTrade[playerid][p_trade_money]));
	    format(MEGAString, 256, "%sCash\t%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_cash]));
	    format(MEGAString, 256, "%sOuros\t%s\n", MEGAString, FormatGrana(playerTrade[playerid][p_trade_ouros]));

	    ShowPlayerDialog(playerid, 12005, DIALOG_STYLE_TABLIST_HEADERS, "Selecione o que deseja modificar", MEGAString, "Selecionar", "Fechar");

	   	if (playerTrade[playerTrade[playerid][p_trade_playerid]][p_trade_ready])
	   	{
	   	    playerTrade[playerTrade[playerid][p_trade_playerid]][p_trade_ready] = 0;

	   	    SendClientMessage(playerTrade[playerid][p_trade_playerid], COLOR_GREY, "Houve uma alteração nos valores, você deve confirmar novamente.");
	   	}

    	playerUpdateTradeTextdraws(playerid);
    	playerUpdateTradeTextdraws(playerTrade[playerid][p_trade_playerid]);
		return 1;
	}
	#if defined nOnDialogResponse
	    nOnDialogResponse(playerid, dialogid, response, listitem, inputtext);
	#endif
    return 1;
}
#if defined _ALS_OnDialogResponse
	#undef OnDialogResponse
#else
	#define _ALS_OnDialogResponse
#endif
#define OnDialogResponse nOnDialogResponse
#if defined nOnDialogResponse
	forward nOnDialogResponse(playerid, dialogid, response, listitem, inputtext[]);
#endif

