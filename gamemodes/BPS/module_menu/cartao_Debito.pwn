

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Modulo: Cartão de débito
						|    ____  |  |   |        \_____    /                          
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Desenvolvedor do módulo)
						|_________/   |___|        \_________/                                  Descrição: Sistema de cartão de débito


		____________________________________________________________________________________________________________________________________________*/



#define             ITEM_BUY_CELULAR            0
#define             ITEM_BUY_AGENDA	            1
#define             ITEM_BUY_NOTEBOOK           14
#define             ITEM_BUY_CAPACETE           15
#define             ITEM_BUY_COXAFRANGO         19
#define             ITEM_BUY_KITREPARO          20


stock buyPlayerItem(playerid, iditem, valor)
{
	new string[128];
	
	SetPVarInt(playerid, "valorItem", valor);
	SetPVarInt(playerid, "idItemBuy", iditem);
	
	MEGAString[0] = EOS;
	
	strcat(MEGAString, "Método de pagamento\tValor a ser pago\tSaldo\n");

	format(string, 128, "{DBDCE0}Dinheiro\t{FF0000}-$%s\t{00AA00}$%s\n", FormatGrana(valor), FormatGrana(GetPlayerMoney(playerid)));
	strcat(MEGAString, string);
	format(string, 128, "{DBDCE0}Cartão de débito\t{FF0000}-$%s\t{00AA00}$%s\n", FormatGrana(valor+valor/100), FormatGrana(PlayerInfo[playerid][pConta]));
	strcat(MEGAString, string);

	ShowPlayerDialog(playerid, 2500, DIALOG_STYLE_TABLIST_HEADERS, "{7D8084}Efetuando uma compra", MEGAString, "Confirmar", "Cancelar");
}

stock getPlayerItemBuy(playerid, itembuy)
{
	new string[356];
	
	switch (itembuy) {
	
		case ITEM_BUY_CELULAR:
		{
			new randphone = 80000 + random(9999);
			PlayerInfo[playerid][numeroCelular] = randphone;
			format(string, sizeof(string), "Seu novo número de celular é %d", randphone);
			SendClientMessage(playerid, -1, string);
			SendClientMessage(playerid, -1, "Dê uma olhada nos seus documentos /rg");
			SendClientMessage(playerid, -1, "Dica: Digite /ajudacelular em caso de dúvidas");
		}
	    case ITEM_BUY_AGENDA:
		{
			PlayerInfo[playerid][pPhoneBook] = 1;
			SendClientMessage(playerid, -1, "   Nova agenda telefônica comprada!");
			SendClientMessage(playerid, -1, "Server: Digite /agenda <id/nome> ou use /agendatel para adicionar/remover contatos da agenda! ");
		}
		case 2:
		{
			gDice[playerid] = 1;
			SendClientMessage(playerid, -1, "   Você comprou um dado! Aproveite.");
			SendClientMessage(playerid, -1, "Server: Digite /dado");
		}
		case 3:
		{
			Condom[playerid] ++;
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
			SendClientMessage(playerid, -1, "Camisinha comprada.");
			SendClientMessage(playerid, -1, "Agora você pode fazer sexo com segurança.");
		}
		case 5:
		{
       		givePlayerItem(playerid, ITEM_TYPE_COMIDACRU, 19582, 1, "Carne Crua");

		    SendClientMessage(playerid, -1, "Você comprou 1 peça de Carne para cozinhar.");
		}
		case 6:
		{
        	SendClientMessage(playerid, -1, "Você comprou uma carteira de cigarro com 20 cigarros, use: /fumar.");
        	PlayerInfo[playerid][pCigarros] = 20;
    	}
    	case 7:
    	{
    		SendClientMessage(playerid, -1, "Galão de Gasolina comprada, USE: /incendio para incendiar o local.");
        	PlayerInfo[playerid][pGalao] = true;
     	}
     	case 8:
     	{
     	    SendClientMessage(playerid, -1, "Isqueiro comprado, Agora você pode usar /incendio.");
        	PlayerInfo[playerid][pIsqueiro] = true;
		}
		case 9:
		{
			SendClientMessage(playerid, -1, "Patins comprado, Agora você pode andar de patins usando /patins.");
			PlayerInfo[playerid][pPatins] = true;
		}
		case 10:
		{
			SendClientMessage(playerid, -1, "JBL comprado, Você pode pegar ele em seu inventário!");
			givePlayerItem(playerid, ITEM_TYPE_RADIO, 2226, 1, "JBL CHARGE 2");
			PlayerInfo[playerid][segurandoRadio] = false;
		}
		case 11:
		{
			SendClientMessage(playerid, -1, "Chave de Fenda comprada, ela está em seu inventário!");
			givePlayerItem(playerid, ITEM_TYPE_CHAVEFENDA, 18644, 1, "Chave de Fenda");
		}
		case 12:
		{
			SendClientMessage(playerid, COLOR_GRAD4, "Chave Fixa comprada, ela está em seu inventário!");
			givePlayerItem(playerid, ITEM_TYPE_CHAVEFIXA, 19627, 1, "Chave Fixa");
		}
		case 13:
		{
			SendClientMessage(playerid, COLOR_GRAD4, "Chave Biela comprada, ela está em seu inventário!");
			givePlayerItem(playerid, ITEM_TYPE_CHAVEBIELA, 18633, 1, "Chave Biela");
		}
		case ITEM_BUY_NOTEBOOK:
		{
			SendClientMessage(playerid, COLOR_GRAD4, "Notebook comprado, você agora pode receber/enviar e-mails usando /email!");
			givePlayerItem(playerid, ITEM_TYPE_NOTEBOOK, 19893, 1, "Notebook");
			SendEmailToNick("Brasil Play Start", PlayerName[playerid], "Você acaba de criar uma conta. Seu limite de mensagens na caixa de entrada é de 25. Tenha um bom jogo!");
		}
		case ITEM_BUY_CAPACETE:
		{
			SendClientMessage(playerid, COLOR_GRAD4, "Escolha um capacete para comprar!");
		    ShowModelSelectionMenu(playerid, CapaceteList, "Escolha um capacete", 50, 0x000000AA);
  		}
  		case 16:
		{
			SendClientMessage(playerid, COLOR_GRAD4, "Você comprou 5 garrafas d'agua.");
		    givePlayerItem(playerid, ITEM_TYPE_GARRAFA, 1668, 5, "Garrafa d'agua");
  		}
  		case 17:
  		{
  			SendClientMessage(playerid, COLOR_GRAD4, "Regador comprado, veja em sua mochila apertando 'N'");
			givePlayerItem(playerid, ITEM_TYPE_REGADOR, 19621, 1, "Regador de plantas");
		}
		case 18:
		{
		    new vehid = GetPlayerVehicleID(playerid), BuyVehicleId = GetPVarInt(playerid, "buyVehicleID");
		
		   	if (vehid == CarrosConce[BuyVehicleId][ConceID])
  			{
				format(string, sizeof string, "Parabéns! Você pagou {00AA00}$%s {FFFFFF}por este {00FFFF}%s {FFFFFF}, use /veiculo ajuda!", FormatGrana(CarrosConce[BuyVehicleId][ConceValue]), getVehicleName(vehid));
				SendClientMessage(playerid, -1, string);
				SendClientMessage(playerid, -1, "A concessionária já encomendou outro veículo do mesmo modelo, em breve estará à venda!");
				SendClientMessage(playerid, -1, "Pague corretamente as despesas do carro, caso contrario ele será {FF0000}vendido{FFFFFF}!");

				if ((GivePlayerCar(playerid, CarrosConce[BuyVehicleId][ConceModel], CarrosConce[BuyVehicleId][ConceValue]/3, vehid)) == -1) {
				
					format(string, sizeof string, "Você já excedeu o limite de {00FFFF}%d {FFFFFF}carros!", MAX_PLAYER_CARROS);
					SendClientMessage(playerid, -1, string);
					
					format(string, sizeof string, "Você foi reembolsado com {00AA00}$%s{FFFFFF} na sua carteira, por não estar em um veículo.", FormatGrana(GetPVarInt(playerid, "valorItem")));
					SendClientMessage(playerid, -1, string);
					
					GivePlayerMoney(playerid, -GetPVarInt(playerid, "valorItem"));

					return true;
				}

				CarrosConce[BuyVehicleId][ConceID] = INVALID_VEHICLE_ID;
				DestroyDynamic3DTextLabel(CarrosConce[BuyVehicleId][ConceText]);
				CarrosConce[BuyVehicleId][ConceText] = Text3D:-1;

				SetTimerEx("restoreCar", 60000, false, "i", BuyVehicleId);
			}
			else
			{
			    format(string, sizeof string, "Você foi reembolsado com {00AA00}$%s{FFFFFF} na sua carteira, por não estar em um veículo.", FormatGrana(GetPVarInt(playerid, "valorItem")));
				SendClientMessage(playerid, -1, string);
				    
			    GivePlayerMoney(playerid, GetPVarInt(playerid, "valorItem"));
			}
		}
		case ITEM_BUY_COXAFRANGO:
  		{
  			SendClientMessage(playerid, -1, "Você comprou 1 coxa de frango para cozinhar.");
			givePlayerItem(playerid, ITEM_TYPE_COMIDACRU, 19847, 1, "Coxa de Frango Crua");
		}
		case ITEM_BUY_KITREPARO:
  		{
  			SendClientMessage(playerid, -1, "Você comprou 1 coxa de frango para cozinhar.");
  			
  			givePlayerItem(playerid, ITEM_TYPE_REPAIR, 19921, 5, "Kit reparo de veiculo");
		}
  	}
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if (dialogid == 2500)
	{
     	if (response)
	    {
	        new string[128];
	    
	        switch (listitem)
			{
	            case 0:
				{
		            if (GetPlayerMoney(playerid) < GetPVarInt(playerid, "valorItem")) return SendClientMessage(playerid, -1, "Você não tem esse valor em sua carteira.");
		            
		            getPlayerItemBuy(playerid, GetPVarInt(playerid, "idItemBuy"));
		            GivePlayerMoney(playerid, -GetPVarInt(playerid, "valorItem"));
		            
		            PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);

		            format(string, sizeof string, "Você acaba de pagar {00AA00}$%s{FFFFFF} de sua carteira.", FormatGrana(GetPVarInt(playerid, "valorItem")));
					SendClientMessage(playerid, -1, string);
					
					DepositPropertie(playerid, GetPVarInt(playerid, "valorItem"));
				}
				case 1:
				{
		            new valorTotal = GetPVarInt(playerid, "valorItem") + GetPVarInt(playerid, "valorItem")/1000,
						bancoFiliado = PlayerInfo[playerid][pBancoFiliado];
		            
		            if (bancoFiliado < 1) return SendClientMessage(playerid, -1, "Você não é filiado a nenhum banco, vá até algum para filiar-se.");
		        
					if (PlayerInfo[playerid][pConta] < valorTotal) return SendClientMessage(playerid, -1, "Você não tem esse valor em sua conta bancária.");
					
					getPlayerItemBuy(playerid, GetPVarInt(playerid, "idItemBuy"));
					PlayerInfo[playerid][pConta] -= valorTotal;
					
					PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
					
					PropInfo[bancoFiliado][eTill] += GetPVarInt(playerid, "valorItem")/100;
					atualizarPropText(bancoFiliado);
					savePropertie(bancoFiliado);
					
					format(string, sizeof string, "Você acaba de pagar {00AA00}$%s{FFFFFF} com o seu cartão de débito.", FormatGrana(valorTotal));
					SendClientMessage(playerid, -1, string);
					
					DepositPropertie(playerid, GetPVarInt(playerid, "valorItem"));
				}
		    }
		}
	}
	#if defined passOnDialogResponse
    	passOnDialogResponse(playerid, dialogid, response, listitem, inputtext);
	#endif
	return 1;
}
#if defined _ALS_OnDialogResponse
	#undef OnDialogResponse
#else
	#define _ALS_OnDialogResponse
#endif
#define OnDialogResponse passOnDialogResponse
#if defined passOnDialogResponse
    forward passOnDialogResponse(playerid, dialogid, response, listitem, inputtext[]);
#endif
