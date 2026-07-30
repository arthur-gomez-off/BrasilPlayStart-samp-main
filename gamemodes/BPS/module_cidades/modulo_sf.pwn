stock playerEntrarInterior(playerid)
{
	if (gettime() < GetPVarInt(playerid, "enterInteriorFlood")) return true;

	SetPVarInt(playerid, "enterInteriorFlood", gettime() + 1);

	// Cativeiros para sequestradores
	if (PlayerToPoint(1.0, playerid, 2919.8228,2117.9873,17.8955))     // Entrada do Cativeiro I
	{
		SetPlayerPos(playerid, 2542.0439,-1303.9512,1025.0703);
		PlayerInfo[playerid][pInt] = 2;
		SetPlayerInterior(playerid, 2);
		SetPlayerVirtualWorld(playerid, 1001);
	}
	
	else if (PlayerToPoint(1.0, playerid, 2811.0066,2919.7876,36.5046))     // Entrada do Cativeiro II
	{
		SetPlayerPos(playerid, 2542.0439,-1303.9512,1025.0703);
		PlayerInfo[playerid][pInt] = 2;
		SetPlayerInterior(playerid, 2);
		SetPlayerVirtualWorld(playerid, 1002);
	}
	else if (PlayerToPoint(1.0, playerid, 2007.0468,2910.1699,47.8231))     // Entrada do Cativeiro III
	{
		SetPlayerPos(playerid, 2542.0439,-1303.9512,1025.0703);
		PlayerInfo[playerid][pInt] = 2;
		SetPlayerInterior(playerid, 2);
		SetPlayerVirtualWorld(playerid, 1003);
	}
	else if (PlayerToPoint(1, playerid, 2542.0439,-1303.9512,1025.0703))       // Saida dos Cativeiros
	{
	    if (GetPlayerVirtualWorld(playerid) == 1001) SetPlayerPos(playerid, 2919.8228,2117.9873,17.8955);
	    else if (GetPlayerVirtualWorld(playerid) == 1002) SetPlayerPos(playerid, 2811.0066,2919.7876,36.5046);
	    else if (GetPlayerVirtualWorld(playerid) == 1003) SetPlayerPos(playerid, 2007.0468,2910.1699,47.8231);
		PlayerInfo[playerid][pInt] = 0;
		SetPlayerInterior(playerid, 0);
		SetPlayerVirtualWorld(playerid, 0);
	}
	// ----------------------------------------------------------------------------------------------------------------------

	new string[128];

	if (beingAbducted[playerid] == true)
	{
	   	format(string, sizeof(string), "* O jogador sequestrado: %s, não pode entrar em interiores, apenas Cativeiro.", PlayerName(playerid));
		SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		return true;
	}

	if( lastPickup[playerid] != -1 || properties[lastPickup[playerid]][eType] > 0 ) {

	    new
		  	id = propPickups[lastPickup[playerid]],
		   	Float:x,
		   	Float:y,
	     	Float:z
	  	;

		GetPropertyEntrance(id, x, y, z);
		if (IsPlayerInRangeOfPoint(playerid, 3.0, x, y, z)) {

			SetPVarInt(playerid, "propId", id);
			ShowPlayerDialog(playerid, 145, DIALOG_STYLE_LIST, "Escolha uma opção", "Entrar na empresa\nEntrar no cofre", "Entrar", "Fechar");
		   	return 1;
		}
	}

 	if (currentInt[playerid] > -1 && GetPlayerInterior(playerid) == GetPropertyInteriorId(currentInt[playerid])) {

    	new
			id = currentInt[playerid],
			Float:x,
		 	Float:y,
		 	Float:z,
			Float:a
		;

		GetPropertyExit( id, x, y, z );

		if (IsPlayerInRangeOfPoint(playerid,2.0,x,y,z)) {

			a = GetPropertyEntrance(id, x, y, z);
			SetPlayerPos(playerid, x, y, z);
			SetPlayerFacingAngle(playerid, a);
			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			currentInt[playerid] = -1;

			CP[playerid] = 0;
			return 1;
		}
	}

   	if(HouseEntered[playerid] < 900) {

		if (PlayerToPoint(2.0, playerid,HouseInfo[HouseEntered[playerid]][hExitx], HouseInfo[HouseEntered[playerid]][hExity], HouseInfo[HouseEntered[playerid]][hExitz]))
		{
		    new hh = HouseEntered[playerid];
			SetPlayerInterior(playerid,0);
			SetPlayerPosHouse(playerid,HouseInfo[HouseEntered[playerid]][hEntrancex],HouseInfo[HouseEntered[playerid]][hEntrancey],HouseInfo[HouseEntered[playerid]][hEntrancez]);
			PlayerInfo[playerid][pInt] = 0;
			PlayerInfo[playerid][pLocal] = 255;
			HouseEntered[playerid] = 900;
			SetPlayerVirtualWorld(playerid, 0);
			destroyMoveisHouse(hh);
			return true;
		}
	}

	for(new i = 0; i < sizeof(HouseInfo); ++i)
	{
		if(IsPlayerInRangeOfPoint(playerid, 1.0, HouseInfo[i][hEntrancex], HouseInfo[i][hEntrancey], HouseInfo[i][hEntrancez]))
		{
			if(IsPlayerOwnerHouse(playerid, i) || HouseInfo[i][hLock] == 0 || PlayerInfo[playerid][pAdmin] >= 1337)
			{
				SetPlayerInterior(playerid, HouseInfo[i][hInt]);
				SetPlayerPosHouse(playerid, HouseInfo[i][hExitx],HouseInfo[i][hExity],HouseInfo[i][hExitz]);
				GameTextForPlayer(playerid, "~w~Bem vindo em casa", 5000, 1);
				PlayerInfo[playerid][pInt] = HouseInfo[i][hInt];
				PlayerInfo[playerid][pLocal] = i;
				HouseEntered[playerid] = i;
					
				if (HouseInfo[i][hModo] != 5) SetPlayerVirtualWorld(playerid, HouseInfo[i][hWorld]) ;
					
				createMoveisHouse(i);

			} else {
				GameTextForPlayer(playerid, "~r~Fechado", 5000, 1);
			}
			return 1;
		}
	}

   	for(new b = 0; b < sizeof(FBizzInfo); b++) {

		if (PlayerToPoint(1.0, playerid, FBizzInfo[b][fbEntranceX], FBizzInfo[b][fbEntranceY], FBizzInfo[b][fbEntranceZ])) {

			SetPlayerVirtualWorld(playerid, b);
			SetPlayerInterior(playerid, 3);
			SetPlayerPos(playerid, 293.0546,310.0054,999.1521);
			return 1;
		}
	}

	if (IsPlayerInRangeOfPoint(playerid, 2.0, 293.0546,310.0054,999.1521)) {

		new b = GetPlayerVirtualWorld(playerid);

		SetPlayerPos(playerid, FBizzInfo[b][fbEntranceX], FBizzInfo[b][fbEntranceY], FBizzInfo[b][fbEntranceZ]);
		SetPlayerInterior(playerid, 0);
		SetPlayerVirtualWorld(playerid, 0);
		return 1;
	}

	if (IsPlayerInRangeOfPoint(playerid, 1.0, 2.6812,33.1429,1199.5938)) {

	    if (GetPVarInt(playerid, "jatoId") != INVALID_VEHICLE_ID) {

	        static Float:x, Float:y, Float:z, Float:angul;
		    GetVehiclePos(GetPVarInt(playerid, "jatoId"), x, y, z);
		    GetVehicleZAngle(GetPVarInt(playerid, "jatoId"), angul);
		    SetPlayerInterior(playerid, 0);
		    SetPlayerVirtualWorld(playerid, 0);
		    GetXYInFrontOfPoint(x, y, angul, 3.5);
		    GetXYInDireitaPlane(x, y, angul, 3.0);
		    SetPlayerPos(playerid, x, y, z - 0.1);
		    GivePlayerWeapon(playerid, 46, 1);
		    SetPVarInt(playerid, "jatoId", INVALID_VEHICLE_ID);
	    }
	}

	else if (IsPlayerInRangeOfPoint(playerid, 1.5, -26.3874,42.8232,1000.3384)) {

		if (GetPVarInt(playerid, "playerEnforcer") != INVALID_VEHICLE_ID) {

			static Float:x, Float:y, Float:z, Float:angul;
			GetVehiclePos(GetPVarInt(playerid, "playerEnforcer"), x, y, z);
			GetVehicleZAngle(GetPVarInt(playerid, "playerEnforcer"), angul);
			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			GetXYInTrasOfPoint(x, y, angul, 4.3);
			SetPlayerPos(playerid, x, y, z - 0.1);
			SetPVarInt(playerid, "playerEnforcer", INVALID_VEHICLE_ID);
		}
	}
	
	else if(PlayerToPoint(1, playerid, 503.2368,-75.3880,998.7651) && barexit[playerid] >= 1)
	{
		Controle(playerid, 1);
		ShowPlayerDialog(playerid, 200, DIALOG_STYLE_LIST, "Bar", "Dominar\nEquipar\nPegar Grana", "Confirmar", "Cancelar");
	}
	
	else if (PlayerToPoint(1.0, playerid,-26.8017,-89.5741,1003.5469))
	{
		ForT:c247(playerid);
	}
	
	else if (PlayerToPoint(3.5, playerid, 1479.61353, -1658.53577, 14.35573))
	{
		showPlayerStore(playerid);
	}
	
	else if (PlayerToPoint(2.5, playerid,2151.8035,1609.6300,847.6677))
	{
		new id = GetPVarInt(playerid, "propId");
		new Float:x;
		new	Float:y;
		new	Float:z;
		new	Float:a;

		GetPropertyExit( id, x, y, z );

		a = GetPropertyEntrance( id, x, y, z );
		SetPlayerPos( playerid, x, y, z );
		SetPlayerFacingAngle( playerid, a );
		SetPlayerInterior( playerid, 0 );
		SetPlayerVirtualWorld( playerid, 0 );
		currentInt[playerid] = -1;
		PlayerPlaySound(playerid, 0, 0.0, 0.0, 0.0);

		CP[playerid] = 0;
	}
	else if(IsPlayerInRangeOfPoint(playerid, 2.0, 1566.4037,-2161.8958,13.5547))
	{
		ShowPlayerDialog(playerid, 49, DIALOG_STYLE_TABLIST_HEADERS, "HQ Mecânicos",
		"{FFFFFF}Produto\t{00AA00}Preço\t{00FFFF}{FFFFFF}Unidades\n\
		Kit reparo de veiculo\t{00AA00}$2.000\t{00FFFF}1 Unidade(s)\n\
		Kit reparo de veiculo\t{00AA00}$2.500\t{00FFFF}3 Unidade(s)\n\
		Kit reparo de veiculo\t{00AA00}$4.000\t{00FFFF}5 Unidade(s)",
		"Comprar", "Fechar");
		Controle(playerid, 1);
	}
			else if(IsPlayerInRangeOfPoint(playerid, 1.0, 1165.2799,-1322.6780,-44.2836))
			{
			    ShowPlayerDialog(playerid, 131, DIALOG_STYLE_TABLIST_HEADERS, "Menu do Hospital",
			    "{FFFFFF}Produto\t{00AA00}Preço\t{00FFFF}Unidades\t{FFFFFF}Função\n\
				Contrato Hospitalar\t{00AA00}$1.990\t1 Unidade(s)\t{AAAAAA}Leva o paciênte até em casa\n\
				Contrato Hospitalar\t{00AA00}$3.900\t2 Unidade(s)\t{AAAAAA}Leva o paciênte até em casa\n\
				Contrato Hospitalar\t{00AA00}$8.950\t5 Unidade(s)\t{AAAAAA}Leva o paciênte até em casa",
				"Comprar", "Fechar");
				Controle(playerid, 1);
			}
		    else if(IsPlayerInRangeOfPoint(playerid, 2.0, 941.9362,2176.6089,1011.0234))
		    {
		        MEGAString[0] = EOS;
		        strcat(MEGAString, "Item\tPreço\tDano\n");

				strcat(MEGAString, "Explosivo C4\t{00AA00}$5.000\t{FF0000}Morte\n");
				strcat(MEGAString, "Mina Terrestre\t{00AA00}$20.000\t{FF0000}Morte\n");
				strcat(MEGAString, "Semente de maconha\t{00AA00}$2.000\tN/A\n");
				strcat(MEGAString, "Coquetel Volotov (3 Unidades)\t{00AA00}$5.000\t{FF0000}-60\n");
				strcat(MEGAString, "Lata de Spray\t{00AA00}$2.000\tN/A\n");
				strcat(MEGAString, "Katana\t{00AA00}$25.000\t{FF0000}-21\n");
				strcat(MEGAString, "Caixa de equipamentos P\t{00AA00}$10.000\tN/A\n");
				strcat(MEGAString, "Caixa de equipamentos M\t{00AA00}$15.000\tN/A\n");
				strcat(MEGAString, "Caixa de equipamentos G\t{00AA00}$25.000\tN/A\n");

				ShowPlayerDialog(playerid, 8974, DIALOG_STYLE_TABLIST_HEADERS, " Mercado negro", MEGAString, "Comprar", "Fechar");
			}
			else if(IsPlayerInRangeOfPoint(playerid, 2.0, 1918.7303,173.7474,37.2722))
			{
	  			if(PlayerIsAgricultor(playerid))
				{
				    if(!GetPVarInt(playerid, "AGRTrampando")){

						SendClientMessage(playerid, COLOR_YELLOW, "* Voce agora esta trabalhando de agricultor.");
						SendClientMessage(playerid, COLOR_YELLOW, "- Vá até a roça e aguarde 15 segundos para começar a trabalhar");
					    if(PlayerInfo[playerid][pSex] == 1)SetPlayerSkin(playerid, 78);
					    else SetPlayerSkin(playerid, 77);
					    SetPVarInt(playerid, "AGRTrampando", 1);
					}
					else{

					    SetPlayerSkin(playerid, PlayerInfo[playerid][pSkin]);
	                    SetPVarInt(playerid, "AGRTrampando", 0);
	                    SendClientMessage(playerid, COLOR_YELLOW, "* Voce agora não esta mais trabalhando de agricultor.");
						DisablePlayerCheckpoint(playerid);
						CP[playerid]=0;
					}
				}
				else
				    SendClientMessage(playerid, -1, "Você nao é um agricultor.");
			}
			// Acessórios
			else if(PlayerToPoint(2.0, playerid, 167.0412,-168.8854,1009.6802))
			{
	  			if(GetPlayerMoney(playerid) < 1000)
	     			return SendClientMessage(playerid, -1, "Você não tem $1.000 !");

	            ShowModelSelectionMenu(playerid, OculosList, "Escolha seu Oculos", 50, 0x000000AA);
	            SendClientMessage(playerid, COLOR_YELLOW2, "Atendente: Por favor, escolha um oculos do seu gosto!");
		   	}
			else if(PlayerToPoint(2.0, playerid, 173.0898,-165.9161,1009.6730))
			{
	  			if(GetPlayerMoney(playerid) < 1000)
	     			return SendClientMessage(playerid, -1, "Você não tem $1.000 !");

	            ShowModelSelectionMenu(playerid, RelogiosList, "Escolha se Relogio", 50, 0x000000AA);
	            SendClientMessage(playerid, COLOR_YELLOW2, "Atendente: Por favor, escolha um relógio do seu gosto!");
		   	}
			else if(PlayerToPoint(2.0, playerid, 173.4013,-160.9632,1009.6730))
			{
	  			if(GetPlayerMoney(playerid) < 1000)
	     			return SendClientMessage(playerid, -1, "Você não tem $1.000 !");

	            ShowModelSelectionMenu(playerid, BonesList, "Escolha seu Bone", 50, 0x000000AA);
	            SendClientMessage(playerid, COLOR_YELLOW2, "Atendente: Por favor, escolha um boné/chapéu do seu gosto!");
		   	}
			else if(PlayerToPoint(2.0, playerid, 167.0598,-163.2104,1009.6730))
			{
		  		if(GetPlayerMoney(playerid) < 1000)
		     		return SendClientMessage(playerid, -1, "Você não tem $1.000 !");

				ShowModelSelectionMenu(playerid, BandanasList, "Escolha sua Bandana", 50, 0x000000AA);
		        SendClientMessage(playerid, COLOR_YELLOW2, "Atendente: Por favor, escolha uma bandana do seu gosto!");
		 	}
			else if(PlayerToPoint(2.0, playerid, 176.2020,-169.9709,1009.6730))
			{
		  		if(GetPlayerMoney(playerid) < 1000)
		     		return SendClientMessage(playerid, -1, "Você não tem $1.000 !");

				ShowModelSelectionMenu(playerid, GuitarrasList, "Escolha seu acessorio", 50, 0x000000AA);
		        SendClientMessage(playerid, COLOR_YELLOW2, "Atendente: Por favor, escolha um acessório do seu gosto!");
		 	}
		 	// Outros

	        else if(PlayerToPoint(2,playerid,2776.5637,-1601.4424,10.9219) || PlayerToPoint(2,playerid, 2269.7720,-2353.1553,13.5469))
	        {
				TogglePlayerControllable(playerid, 1);
	        	ForT:disfarcebps2017(playerid);
	        }

	      	else if(PlayerToPoint(2, playerid, 2146.64551, 1612.74670, 835.40332))
	        {
	        	new id = GetPVarInt(playerid, "propId");

	        	SetPlayerFaceToPoint(playerid, 2146.64551, 1612.74670);
	        	ApplyAnimation(playerid, "HEIST9","Use_SwipeCard", 4.0, 0, 0, 0, 0, 0);

	        	if (IsPlayerOwnerPropertie( playerid, id )) {

	        	    if (PropInfo [id] [eLaser]) {
	        	        HideAlarm( id );
	        	        DestroyPropertyeLasers( id );
	        	        SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você desativou os lasers, o sistema reativará automaticamente em 5 minutos !");
	        	    } else {
	        	        CreatePropertyeLasers( id );
	        	        SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você ativou os lasers !");
	        	    }

	        	} else {

                    if (PropInfo [id] [eLaser] and IsAMember(playerid)) {

                        if (GetPVarInt(playerid, "desarmandoLasers"))
                            return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você já está tentando desativar os lasers !");

						ShowPlayerDialog(playerid, 300, DIALOG_STYLE_MSGBOX, " ",
						"\t{FF3300}ASSALTO AO COFRE DA EMPRESA:\n\n\
						{FFFFFF}O sistema de lasers está ativado. Você pode tentar desarmá-los.\n\
						Para isso você precisará de 3 ferramentas: {AAFFFF}Chave de Fenda, Chave Fixa e Chave Biela.\n\n\
						{FF2200}OBS: {BBBBBB}Se você passar pelos lasers sem desarmá-los, o alarme irá\n\
						disparar e todos serão avisados!", "Desarmar", "Cancelar");
					} else {
					    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o dono do comércio tem a senha para ativar os lasers !");
					}
				}
	        }

	      	else if(PlayerToPoint(0.8, playerid, 2146.7195,1632.6847,835.1881)) // fora do cofre
	        {
	        	new id = GetPVarInt(playerid, "propId");

	        	SetPlayerFaceToPoint(playerid, 2146.67065, 1633.03381);
	        	ApplyAnimation(playerid, "HEIST9","Use_SwipeCard", 4.0, 0, 0, 0, 0, 0);

	        	if (IsPlayerOwnerPropertie( playerid, id )) {

					if (PropInfo[id][eDoorDestroyed]) {
					    return SendClientMessage(playerid, COLOR_LIGHTRED, "* A porta do cofre está destruida, o seguro irá consertar em alguns minutos !");
					}

					if (PropInfo[id][eDoorOpen]) {
					    ReconstroyPropDoor( id );
					    SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você fechou a porta do cofre !");
					} else {
					    OpenPropDoor( id );
					    SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você abriu a porta do cofre, ela fechará automaticamente em 1 minuto !");
					}

	        	} else {
	        	    SendClientMessage(playerid, COLOR_LIGHTRED, "* Apenas o dono do comércio tem a senha para abrir e fechar a porta do cofre !");
	        	}
	        }

	      	else if(PlayerToPoint(0.8, playerid, 2146.6191,1634.0874,835.0760)) // dentro do cofre
	        {
	        	new id = GetPVarInt(playerid, "propId");

	        	SetPlayerFaceToPoint(playerid, 2146.67065, 1633.03381);
	        	ApplyAnimation(playerid, "HEIST9","Use_SwipeCard", 4.0, 0, 0, 0, 0, 0);

				if (PropInfo[id][eDoorDestroyed]) {
				    return SendClientMessage(playerid, COLOR_LIGHTRED, "* A porta do cofre está destruida, o seguro irá consertar em alguns minutos !");
				}

				if (PropInfo[id][eDoorOpen]) {
				    ReconstroyPropDoor( id );
				    SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você fechou a porta do cofre !");
				} else {
				    OpenPropDoor( id );
				    SendClientMessage(playerid, TEAM_BALLAS_COLOR, "* Você abriu a porta do cofre, ela fechará automaticamente em 1 minuto !");
				}
	        }


	      	else if(PlayerToPoint(2,playerid,361.1929,204.4032,1008.3828))
	        {
	        	ForT:cameras(playerid, #);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 268.4154,77.2977,1001.0391))
	        {
	            ShowAdvogado(playerid, 1);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 198.2904,179.1829,1003.0306) && storeexit[playerid] == 2)
	        {
	            ShowAdvogado(playerid, 2);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 198.2904,179.1829,1003.0306) && storeexit[playerid] == 11)
	        {
	            ShowAdvogado(playerid, 11);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 198.2904,179.1829,1003.0306) && storeexit[playerid] == 16)
	        {
	            ShowAdvogado(playerid, 16);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 219.8365,115.7170,999.0156))
	        {
	            ShowAdvogado(playerid, 33);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 338.0980,37.7896,1001.5156) && GetPlayerVirtualWorld(playerid) == 99)
	        {
	            ShowAdvogado(playerid, 24);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 1.0, 1154.2106,-1324.4526,-44.2836))
	        {
	            ForT:ajustar(playerid);
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.5, 2695.5930,-1704.6952,11.8438))
	        {
	            if (!gArenaOpen) {
	                SendClientMessage(playerid, -1, "Arena fechada !");
				}
				else if(gettime() < GetPVarInt(playerid, "VarDano")) {
					SendClientMessage(playerid, -1, "Você só poderá entrar 1 minuto após tomar dano de alguém !");
				} else {

				    SetTimerEx("cmd_bplaytreinoarena", 30000, false, "i", playerid);
				    GameTextForPlayer(playerid, "Aguarde 30 segundos para entrar na arena~n~~g~entrando...", 30000, 5);
				    TogglePlayerControllable(playerid, false);
				}
	        }
	        else if(IsPlayerInRangeOfPoint(playerid, 2.5, -978.3629,1053.1130,1344.9878))
	        {
				SetPlayerPos(playerid, 2695.5930,-1704.6952,11.8438);
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
				ResetPlayerWeapons(playerid);
				gArenaArmas(playerid);
				DestroyDynamic3DTextLabel(playerArenaText[playerid]);
				playerArenaText[playerid] = Text3D:-1;
				TextDrawHideForPlayer(playerid, TextDrawArena);

				format(string, sizeof string, "* %s saiu da arena de treino!", PlayerName(playerid));
				foreach(new i : Player) {

				    if (PlayerInfo[i][pTraining]) {

				        SendClientMessage(i, COLORGZ_EXE, string);
				    }
				}
				PlayerInfo[playerid][pTraining] = false;
	        }
			else if (PlayerToPoint(5.0,playerid, 1480.2086,-1639.5801,14.1484)) {
		        ForT:caixinha(playerid, #);
			}

			else if (PlayerToPoint(2, playerid, 210.4596,-100.4582,1005.2578) || PlayerToPoint(2, playerid, 161.5581,-83.5712,1001.8047) || PlayerToPoint(2, playerid, 202.4701,-136.1887,1002.8744))
	    	{
				ForT:meuskin(playerid, #);
	    	}
	    	else if (PlayerToPoint(2, playerid, -2033.3137,-117.4329,1035.1719))
	    	{
				ForT:licencas(playerid, #);
	    	}
	        else if(IsPlayerInRangeOfPoint(playerid, 2.0, 768.2192,-3.9873,1000.7203))
			{
				ShowPlayerDialog(playerid, DIALOGID2, DIALOG_STYLE_LIST, "Estilos De Luta", "Cotoveladas\nBoxe\nRua\nKickBoxing\nKarate\nNormal", "confirma", "Cancela");
			}
			else if(PlayerToPoint(2.0, playerid, 2148.7146,-1010.8959,62.5722) || PlayerToPoint(2.0, playerid, 1450.4479,-2287.0803,13.5469) || PlayerToPoint(2.0, playerid, 1919.1384,-1415.4775,13.5703) || PlayerToPoint(2.0, playerid, 1123.7664,-1506.4692,15.7869))
			{
			   	ShowPlayerDialog(playerid, 2572, DIALOG_STYLE_LIST, "Pegar Drogas", "Pegar Maconha\nPegar Cocaina\nPegar Crack\nEsconder Maconha\nEsconder Cocaina\nEsconder Crack\nPegar Safe Maconha\nPegar Safe Cocaina\nPegar Safe Crack", "Confirma", "Cancela");
			}
			else if (PlayerToPoint(2.0, playerid, 1524.4977,-1677.9469,6.2188) ||PlayerToPoint(2.0, playerid, 1565.1235,-1666.9944,28.3956) || PlayerToPoint(2.0, playerid, 246.2975,87.4735,1003.6406))
			{
			    if(storeexit[playerid] == 67){ return true;}
			    if(!IsACop(playerid)){ return true;}
			    Controle(playerid, 1);
	    		ShowPlayerDialog(playerid, 2585, DIALOG_STYLE_LIST, "Elevador Policial", "Garagem\nDepartamento", "Confirma", "Cancela");
	 		}
			else if(PlayerToPoint(1, playerid, 859.4198, -1641.8197, 13.5540))
			{
			        OrgCofre[playerid] = 11;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Policia Federal", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, -1341.9978,496.3586,11.1953))
			{
			        OrgCofre[playerid] = 3;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Forças Armadas", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 323.8644,-1518.2356,36.0325))
			{
			        OrgCofre[playerid] = 2;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre BOPE", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 1568.6442,-1689.9729,6.2188))
			{
			        OrgCofre[playerid] = 1;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Policia Militar", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 400.0611,2539.5366,16.5448))
			{
			        OrgCofre[playerid] = 15;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre As FARC", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 219.2626,108.5960,1010.2118))
			{
			        OrgCofre[playerid] = 16;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre P.R.F", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 1166.3469,-1325.6710,-44.2836))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 4;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Medicos", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 2477.7251,89.5832,26.7737))
			{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 25;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Sons Of Anarchy", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 1060.4423, 1911.5450, 10.8203))
			{
			        OrgCofre[playerid] = 23;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Guerrilheiros Israelitas", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 2323.0171,-1916.9670,13.5859))
			{
			        OrgCofre[playerid] = 26;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre dos Crips", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 479.5926,-1531.1252,19.8107))
			{
			        OrgCofre[playerid] = 24;
	    	        Controle(playerid, 1);
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre da Máfia Cosa Nostra", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 294.0777,-1372.6936,14.0260))
			{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 12;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Máfia Bratva", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	     	else if(PlayerToPoint(1, playerid, 671.9144,-1271.4734,13.6250))
			{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 13;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Yakuza", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}

	     	else if(PlayerToPoint(1, playerid, 687.2863,-472.8064,16.5363))
			{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 28;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Warlocks", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 1690.1144,-2098.9558,13.8343))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 5;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Aztecas", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 1688.1190,-1351.0415,17.4297))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 33;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Policia Civil", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 2514.1301,-1691.2979,14.0460))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 14;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Groove Street", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 1154.1490,-1185.1548,32.0275))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 17;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Ballas", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 2825.3916,-1170.2870,25.2235))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 18;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Vagos", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if(PlayerToPoint(1, playerid, 2247.3445,-1458.7847,24.0243))
	    	{
			    	Controle(playerid, 1);
			    	OrgCofre[playerid] = 21;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Seville Boulevard", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
			}
	    	else if(PlayerToPoint(1, playerid, 2788.4028,-1627.9689,10.9272))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 22;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Triads", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 361.8300,173.5363,1008.3828))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 7;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Governo", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 2281.0020,-2368.7363,13.5469))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 8;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Hitmans", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, 750.9255,-1359.1901,13.5000))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 9;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Repórteres", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
	    	else if(PlayerToPoint(1, playerid, -308.2417,1538.4569,75.5625))
	    	{
	    	        Controle(playerid, 1);
	    	        OrgCofre[playerid] = 20;
	    			ShowPlayerDialog(playerid, 12, DIALOG_STYLE_LIST, "Cofre Estado Islâmico", "Membros\nInformações\nDefinições de Membros\nArea para vendedores\nOutras Definições\nUltimo Login dos Membros\nEquipar", "Confirmar", "Cancelar");
	    	}
			else if (PlayerToPoint(1, playerid,305.05056762695,-159.16743469238,999.59375))
			{
				//COFRE LOJA DE ARMAS 1 SAIDA
				SetPlayerPos(playerid,306.3995,-159.1051,999.5938);
				PlayerInfo[playerid][pInt] = 6;
				SetPlayerInterior(playerid,6);
			}

			else if (PlayerToPoint(1, playerid,301.7848,-76.6545,1001.5156))
			{
				//Instância de tiro - Ammunation
				SetPlayerPos(playerid,301.71704101563,-75.318428039551,1001.515625);
				GameTextForPlayer(playerid, "~w~Instancia de tiro", 5000, 1);
				PlayerInfo[playerid][pInt] = 4;
				SetPlayerInterior(playerid,4);
			}
			else if (PlayerToPoint(1, playerid,301.71704101563,-75.318428039551,1001.515625))
			{
				//Instância de tiro - Ammunation
				SetPlayerPos(playerid,301.7848,-76.6545,1001.5156);
				PlayerInfo[playerid][pInt] = 4;
				SetPlayerInterior(playerid,4);
			}

			else if (PlayerToPoint(1, playerid,-329.7025,1536.6123,76.6117))
			{
				//Entrada HQ EI
				SetPlayerPos(playerid,301.0507,306.1636,1003.5391);
				PlayerInfo[playerid][pInt] = 4;
				SetPlayerInterior(playerid, 4);
				SetPlayerVirtualWorld(playerid, 0);
			}
			else if (PlayerToPoint(1, playerid, 301.0507,306.1636,1003.5391))
			{
				//Saida HQ EI
				SetPlayerPos(playerid,-329.7025,1536.6123,76.6117);
				PlayerInfo[playerid][pInt] = 0;
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
			}

			else if (PlayerToPoint(1.0, playerid, 649.3264,-1353.8356,13.5470))     	// Entrada da San News
			{
				SetPlayerPos(playerid, 982.2499,-1328.6437,701.0859);
				PlayerInfo[playerid][pInt] = 0;
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 10009);
				GameTextForPlayer(playerid, "~w~Aguarde um momento...", 8000, 1);
				TogglePlayerControllable(playerid, false);
				SetTimerEx("tempCongelar", 8000, 0, "i", playerid);
			}
			else if (PlayerToPoint(1.0, playerid, 982.2499,-1328.6437,701.0859))     // Saida da San News
			{
				SetPlayerPos(playerid, 649.3264,-1353.8356,13.5470);
				PlayerInfo[playerid][pInt] = 0;
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
			}

         	else if (PlayerToPoint(2.0, playerid,1800.0864,-1578.3821,14.0739))
			{//Entrada Prisão La Sante
				GameTextForPlayer(playerid, "~w~Prisao La Sante", 5000, 1);
				SetPlayerInterior(playerid, 1);
				SetPlayerVirtualWorld(playerid, 99);
				SetPlayerPos(playerid, 344.7534,39.0710,1001.5156);
			}
         	else if (PlayerToPoint(1.0, playerid, 344.7534,39.0710,1001.5156))
			{//Saida Prisão La Sante
			    if(PlayerInfo[playerid][pJailed] > 0) {
			        return  SendClientMessage(playerid, COLOR_LIGHTRED, "* Você ainda é um detento !");
			    }

			    GameTextForPlayer(playerid, "~w~Los Santos", 5000, 1);
			    SetPlayerInterior(playerid,0);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid,1800.0864,-1578.3821,14.0739);
			}
//----------------------------
			else if (PlayerToPoint(3, playerid,1481.0116,-1771.4191,18.7958))
			{//Agência de Empregos LS
				GameTextForPlayer(playerid, "~w~Agencia de empregos", 5000, 1);
			    SetPlayerInterior(playerid, 3);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid, 1494.4199,1304.1959,1093.2891);
			}
			else if (PlayerToPoint(2, playerid, 1494.4199,1304.1959,1093.2891))
			{	//Agencia de Empregos Saida
     			GameTextForPlayer(playerid, "~w~Los Santos", 5000, 1);
			    SetPlayerInterior(playerid, 0);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid, 1481.0116,-1771.4191,18.7958);
			}
			// P.R.F
         	else if (PlayerToPoint(3.0, playerid, 2248.0339,-134.3159,26.7618))
			{
			    GameTextForPlayer(playerid, "~w~P.R.F", 5000, 1);
			    SetPlayerInterior(playerid, 10);
			    SetPlayerVirtualWorld(playerid, 16);
				SetPlayerPos(playerid, 222.9435,118.2206,1010.2188);
				SetPlayerFacingAngle(playerid, 1.1462);
			}
   			else if (PlayerToPoint(2.0, playerid, 222.9435,118.2206,1010.2188))
			{
			    GameTextForPlayer(playerid, "~w~HQ P.R.F", 5000, 1);
			    SetPlayerInterior(playerid, 0);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid, 2248.0339,-134.3159,26.7618);
				SetPlayerFacingAngle(playerid, 179.400);
			}
//--
			//HQ Sons Of Anarchy
         	else if (PlayerToPoint(2.0, playerid, 2485.6860,89.4010,26.7737))
			{
			    GameTextForPlayer(playerid, "~w~Bar da Sons", 5000, 1);
			    SetPlayerInterior(playerid, 11);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid, 501.9019,-67.7362,998.7578);
				CP[playerid] = 9988;
			}
			//HQ Warlocks
         	else if (PlayerToPoint(2.0, playerid, 681.6184,-474.1958,16.5363))
			{
			    GameTextForPlayer(playerid, "~w~Bar da Warlocks", 5000, 1);
			    SetPlayerInterior(playerid, 11);
			    SetPlayerVirtualWorld(playerid, 28);
				SetPlayerPos(playerid, 501.9019,-67.7362,998.7578);
				CP[playerid] = 9988;
				storeexit[playerid] = 28;
			}
   			else if (PlayerToPoint(2.0, playerid, 501.9019,-67.7362,998.7578))
			{
			    if ( GetPlayerVirtualWorld(playerid) == 0 ) {
				    GameTextForPlayer(playerid, "~w~HQ Sons Of Anarchy", 5000, 1);
				    SetPlayerInterior(playerid, 0);
				    SetPlayerVirtualWorld(playerid, 0);
					SetPlayerPos(playerid, 2485.6860,89.4010,26.7737);
				}
				else if ( storeexit[playerid] == 28 ) {
				    GameTextForPlayer(playerid, "~w~HQ Warlocks", 5000, 1);
				    SetPlayerInterior(playerid, 0);
				    SetPlayerVirtualWorld(playerid, 0);
					SetPlayerPos(playerid, 681.6184,-474.1958,16.5363);
				}
				else if ( barexit[playerid] == 2 ) {

                    UpdateBarText(barexit[playerid]);
					SetPlayerVirtualWorld(playerid, 0);
		    		SetPlayerInterior(playerid, 0);
		    		SetPlayerFacingAngle(playerid, 130.5600);
				    SetPlayerPos(playerid,1044.2007,-1291.3794,13.7769);
				    PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		barexit[playerid] = 0;
				}
				else if(barexit[playerid] == 3) {

                    UpdateBarText(barexit[playerid]);
					SetPlayerVirtualWorld(playerid, 0);
		    		SetPlayerInterior(playerid, 0);
		    		SetPlayerFacingAngle(playerid, 130.5600);
				    SetPlayerPos(playerid,776.4116,-1036.1841,24.2753);
				    PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		barexit[playerid] = 0;
				}
				else if(barexit[playerid] == 5) {

                    UpdateBarText(barexit[playerid]);
					SetPlayerVirtualWorld(playerid, 0);
		    		SetPlayerInterior(playerid, 0);
		    		SetPlayerFacingAngle(playerid, 130.5600);
				    SetPlayerPos(playerid,2850.9463,-1532.4783,11.0991);
				    PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		barexit[playerid] = 0;
				}
			}
//--
			else if (PlayerToPoint(3, playerid,1548.8167,-1366.2247,326.2109))
			{
	    		SetPlayerPos(playerid, 1572.1115,-1332.5288,16.4844);
	    		PlayerInfo[playerid][pInt] = 0;
			}

			else if (PlayerToPoint(1, playerid,305.05056762695,-159.16743469238,999.59375))
			{
				SetPlayerPos(playerid,306.3995,-159.1051,999.5938);
				PlayerInfo[playerid][pInt] = 6;
				SetPlayerInterior(playerid,6);
			}
			else if (PlayerToPoint(2, playerid,2476.0576,-1750.4755,13.5469))
			{
			    if(PlayerInfo[playerid][pHelper] < 1)
			    {
			        SendClientMessage(playerid, COR_HELPER, "[ERRO] Você não é um Helper e não pode entrar na HQ deles!");
			        return true;
			    }
				SetPlayerPos(playerid,421.1092,2536.4766,10.0000);
				GameTextForPlayer(playerid, "~w~HQ HELPER", 5000, 1);
				PlayerInfo[playerid][pInt] = 10;
				SetPlayerInterior(playerid,10);
				SetPlayerVirtualWorld(playerid, 1);
			}
			else if (PlayerToPoint(2, playerid,421.1092,2536.4766,10.0000))
			{
				SetPlayerPos(playerid,2476.0576,-1750.4755,13.5469);
				GameTextForPlayer(playerid, "~w~LOS SANTOS", 5000, 1);
				PlayerInfo[playerid][pInt] = 0;
				SetPlayerInterior(playerid,0);
				SetPlayerVirtualWorld(playerid, 0);
			}
			else if(PlayerToPoint(1.0, playerid,-2027.0715,-103.6059,1035.1818))
			{
                SetPlayerPos(playerid,952.5583,-909.3518,45.7656);
				PlayerInfo[playerid][pInt] = 0;
				PlayerInfo[playerid][pLocal] = 255;
				SetPlayerInterior(playerid, 0);
			}
	        else if(PlayerToPoint(3.0, playerid,246.5878,62.7877,1003.6406))
            {
		    	SetPlayerVirtualWorld(playerid, 0);
		    	SetPlayerInterior(playerid, 0);
		    	SetPlayerPos(playerid,1554.9537,-1675.6584,16.1953);
		    	PlayerInfo[playerid][pInt] = 0;
		    	PlayerInfo[playerid][pLocal] = 255;
		    	storeexit[playerid] = 0;
			}

    		else if(PlayerToPoint(4.0, playerid,390.4640, 173.8098,1008.3828))
            {
		    	SetPlayerVirtualWorld(playerid, 0);
		    	SetPlayerInterior(playerid, 0);
		    	SetPlayerPosHouse(playerid,1124.8303,-2036.9501,69.8830);
		    	PlayerInfo[playerid][pInt] = 0;
		    	PlayerInfo[playerid][pLocal] = 255;
		    	storeexit[playerid] = 0;
			}
	        else if(PlayerToPoint(3, playerid,1836.4064,-1682.4403,13.3493))
	        {//Alhambra Entrance
	    		GameTextForPlayer(playerid, "~w~Alhambra", 5000, 1);
	    		SetPlayerInterior(playerid, 17);
	     		SetPlayerVirtualWorld(playerid, 0);
	     		SetPlayerPos(playerid,493.3891,-22.7212,1000.6797);
	    		PlayerInfo[playerid][pInt] = 17;
        	}
	    	else if(PlayerToPoint(3.0, playerid,493.3891,-22.7212,1000.6797))
	        {//Saida Alhambra

	    		SetPlayerInterior(playerid, 0);
	     		SetPlayerVirtualWorld(playerid, 0);
	     		SetPlayerPos(playerid,1836.4064,-1682.4403,13.3493);
	    		PlayerInfo[playerid][pInt] = 0;
	    		PlayerInfo[playerid][pLocal] = 255;

	    		if (!PlayerOuvinte[0][playerid] && !PlayerOuvinte[1][playerid]) {
	    			StopAudioStreamForPlayer(playerid);
				}
        	}

//=-=-=-=-=-=-=-=-=| SAÍDA HQ'S DAS ORGANIZAÇÕES |=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=<|
	       	else if (PlayerToPoint(2.0, playerid,-2171.3071,645.2919,1057.5938))
	        {//SAIDA HQ Seville Boulevard
	        	if(storeexit[playerid] == 21)
	            {
  		 			SetPlayerPos(playerid, 2232.2180,-1458.5508,24.0173);
		   		 	SetPlayerInterior(playerid,0);
			    	SetPlayerFacingAngle(playerid, 0);
			    	PlayerInfo[playerid][pInt] = 0;
			    	PlayerInfo[playerid][pLocal] = 255;
	            	SetPlayerVirtualWorld(playerid, 0);
	            	storeexit[playerid] = 0;
	            }
	        }

            else if (PlayerToPoint(2.0, playerid,238.6815,138.6710,1003.0234))
	        {
	    	    if(storeexit[playerid] == 2)
	    	    {
		    		SetPlayerPos(playerid, 328.0614,-1512.2689,36.0325);
		    		SetPlayerInterior(playerid,0);
		    		SetPlayerFacingAngle(playerid, 0);
		    		PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		SetPlayerVirtualWorld(playerid, 0);
		    		storeexit[playerid] = 0;
				}
	    	    if(storeexit[playerid] == 11)
	    	    {
		    		SetPlayerPos(playerid, 865.3195, -1634.3951, 14.9297);
		    		SetPlayerInterior(playerid,0);
		    		SetPlayerFacingAngle(playerid, 0);
		    		PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		SetPlayerVirtualWorld(playerid, 0);
		    		storeexit[playerid] = 0;
				}
				if(storeexit[playerid] == 8)
	    	    {
		    		SetPlayerPos(playerid, 1780.6324, -1789.2137, 13.5286);
		    		SetPlayerInterior(playerid,0);
		    		SetPlayerFacingAngle(playerid, 0);
		    		PlayerInfo[playerid][pInt] = 0;
		    		PlayerInfo[playerid][pLocal] = 255;
		    		SetPlayerVirtualWorld(playerid, 0);
		    		storeexit[playerid] = 0;
				}
	        }

	        else if(PlayerToPoint(2.0, playerid,246.3772,107.4653,1003.2188))
	        {//Saida HQ Policia Civil

			    SetPlayerInterior(playerid, 0);
			    SetPlayerPos(playerid,1684.5236,-1343.3313,17.4368);
			    PlayerInfo[playerid][pInt] = 0;
			    SetPlayerVirtualWorld(playerid, 0);
			    PlayerInfo[playerid][pLocal] = 255;
	        }

        	else if(PlayerToPoint(2.0, playerid,1684.8771,-2098.8760,13.8343))
        	{//entrada HQ AZTECAS

	    		GameTextForPlayer(playerid, "~w~HQ Los Aztecas", 5000, 1);
	    		SetPlayerInterior(playerid, 5);
	    		SetPlayerPos(playerid,22.8858,1405.1282,1084.4297);
	    		PlayerInfo[playerid][pInt] = 5;
	    		SetPlayerVirtualWorld(playerid, 0);
	    		PlayerInfo[playerid][pLocal] = 255;
	    		storeexit[playerid] = 5;
	        }

	        else if(PlayerToPoint(1.0, playerid,22.8858,1405.1282,1084.4297))
        	{//SAIDA HQ AZTECAS
        	    if(storeexit[playerid] == 5)
        	    {

	    			SetPlayerInterior(playerid, 0);
	    			SetPlayerPos(playerid,1684.8771,-2098.8760,13.8343);
	    			PlayerInfo[playerid][pInt] = 0;
	    			SetPlayerVirtualWorld(playerid, 0);
	    			PlayerInfo[playerid][pLocal] = 255;
	    			storeexit[playerid] = 0;
	    		}
	        }

	        else if (PlayerToPoint(1.0, playerid,2496.0398,-1692.0844,1014.7422))
        	{
        	    if(storeexit[playerid] == 14)
        	    {
	    	//HQ Groove Street Saida
	     			SetPlayerPos(playerid,2495.2939,-1690.3051,14.7656);
	     			SetPlayerInterior(playerid,0);
	     			SetPlayerFacingAngle(playerid, 4.0967);
	    			PlayerInfo[playerid][pInt] = 0;
	    			SetPlayerVirtualWorld(playerid, 0);
	    			PlayerInfo[playerid][pLocal] = 255;
	    			storeexit[playerid] = 0;
	    		}
	        }

	        else if(PlayerToPoint(1.0, playerid,343.7183,304.9376,999.1484))
        	{//SAIDA HQ HITMANS


	     		SetPlayerInterior(playerid, 0);
	     		SetPlayerPos(playerid,2281.2393,-2364.8765,13.5469);
	     		PlayerInfo[playerid][pInt] = 0;
	     		SetPlayerVirtualWorld(playerid, 0);
	     		PlayerInfo[playerid][pLocal] = 255;
     		}
	        else if (PlayerToPoint(2.0, playerid,295.1739,1472.2755,1080.2578))
	        {//SAIDA HQ VAGOS
	            if(storeexit[playerid] == 18)
	            {
			  	    SetPlayerPos(playerid, 2808.3562,-1176.4606,25.3687);
		  		  	SetPlayerInterior(playerid,0);
			    	SetPlayerFacingAngle(playerid, 0);
   	 				PlayerInfo[playerid][pInt] = 0;
     		 		PlayerInfo[playerid][pLocal] = 255;
       		 		SetPlayerVirtualWorld(playerid, 0);
	            	storeexit[playerid] = 0;
	            }
	        }
			else if (PlayerToPoint(1, playerid,306.3995,-159.1051,999.5938))
			{
			//COFRE LOJA DE ARMAS 1 ENTRADA
				SetPlayerPos(playerid,305.05056762695,-159.16743469238,999.59375);
				GameTextForPlayer(playerid, "~w~Cofre", 5000, 1);
				PlayerInfo[playerid][pInt] = 6;
				SetPlayerInterior(playerid,6);
   			}

   			else if (PlayerToPoint(2, playerid,1124.8303,-2036.9501,69.8830))
   			{//Governo LS(Commerce)
			    SetPlayerInterior(playerid,3);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid,390.4640,173.8098,1008.3828);
				GameTextForPlayer(playerid, "~w~Bem vindo O Governo !", 5000, 1);
				PlayerInfo[playerid][pInt] = 3;
	  			storeexit[playerid] = 1717;
			}
			else if (PlayerToPoint(3, playerid,1172.7867,-1323.3781,15.4007))
			{//Hospital LS
				SetPlayerPos(playerid, 1175.8210,-1325.9398,-44.2836);
			    SetPlayerFacingAngle(playerid, 96.2459);
			    SetPlayerInterior(playerid, 10);
			    SetPlayerVirtualWorld(playerid, 0);
			}
			else if (PlayerToPoint(2, playerid, 1175.8210,-1325.9398,-44.2836))
			{	//Hospitais Saida
				SetPlayerPos(playerid, 1172.7867,-1323.3781,15.4007);
			  	SetPlayerFacingAngle(playerid, 344.2101);
			  	SetPlayerInterior(playerid, 0);
			  	SetPlayerVirtualWorld(playerid, 0);
				storeexit[playerid] = 0;
			}

			else if(IsPlayerInRangeOfPoint(playerid, 2.5, 690.7985,-1275.9355,13.5602))
			{//yakuza
			    SetPlayerPos(playerid, 2468.0916,-1698.3778,1013.5078);
			    SetPlayerInterior(playerid, 2);
			    SetPlayerVirtualWorld(playerid, 0);
			}
			else if(IsPlayerInRangeOfPoint(playerid, 2.5, 2468.0916,-1698.3778,1013.5078))
			{//yakuza
			    SetPlayerPos(playerid, 690.7985,-1275.9355,13.5602);
			    SetPlayerInterior(playerid, 0);
			    SetPlayerVirtualWorld(playerid, 0);
			}

			else if(IsPlayerInRangeOfPoint(playerid, 2.5, 289.8943, -1373.6874, 14.8122))
			{//Bratva
			    SetPlayerPos(playerid, 2261.0310,-1135.9053,1050.6328);
			    SetPlayerInterior(playerid, 10);
			    SetPlayerVirtualWorld(playerid, 0);
			}
			else if(IsPlayerInRangeOfPoint(playerid, 2.5, 2261.0310,-1135.9053,1050.6328))
			{//Bratva
			    SetPlayerPos(playerid, 289.8943, -1373.6874, 14.8122);
			    SetPlayerInterior(playerid, 0);
			    SetPlayerVirtualWorld(playerid, 0);
			}

//Entrada e saida Crips
   			else if (PlayerToPoint(2, playerid,2333.3872,-1921.6781,12.4714))
			{//Entrada
			    SetPlayerInterior(playerid,4);
			    SetPlayerVirtualWorld(playerid, 390);
				SetPlayerPos(playerid,222.0102,1141.4846,1082.6094);
				GameTextForPlayer(playerid, "~w~HQ~b~ Crips", 5000, 1);
				PlayerInfo[playerid][pInt] = 4;
			}
   			else if (PlayerToPoint(2, playerid,222.0102,1141.4846,1082.6094))
			{//Saida
			    SetPlayerInterior(playerid,0);
			    SetPlayerVirtualWorld(playerid, 0);
				SetPlayerPos(playerid,2333.3872,-1921.6781,12.4714);
				GameTextForPlayer(playerid, "~w~Saiu da HQ~b~ Crips", 5000, 1);
				PlayerInfo[playerid][pInt] = 0;
			}

/*        							  FARC HQ 											*/

			else if (PlayerToPoint(3, playerid,424.2209,2536.6211,16.1484))
			{   // Interior FARC Entrada
				SetPlayerPos(playerid, 22.8858,1405.1282,1084.4297);
				GameTextForPlayer(playerid, "~y~Interior FARC", 5000, 1);
				PlayerInfo[playerid][pInt] = 5;
				SetPlayerInterior(playerid, 5);
				SetPlayerVirtualWorld(playerid, 15);
			}
			else if (PlayerToPoint(2, playerid,22.8858,1405.1282,1084.4297))
			{   // Interior FARC Saida
				if( GetPlayerVirtualWorld(playerid) == 15 )
				{
					SetPlayerPos(playerid,424.2209,2536.6211,16.1484);
					GameTextForPlayer(playerid, "~w~Las Venturas", 5000, 1);
					PlayerInfo[playerid][pInt] = 0;
					SetPlayerInterior(playerid,0);
					SetPlayerVirtualWorld(playerid, 0);
				}
			}

/*        							  Triad HQ 											*/

			else if (PlayerToPoint(3, playerid,2770.6521,-1628.1273,12.1775))
			{   // Interior Triad Entrada
				SetPlayerPos(playerid, 2214.7134,-1150.4315,1025.7969);
				GameTextForPlayer(playerid, "~w~HQ Triad", 5000, 1);
				PlayerInfo[playerid][pInt] = 15;
				SetPlayerInterior(playerid, 15);
				SetPlayerVirtualWorld(playerid, 22);
			}
			else if (PlayerToPoint(2, playerid, 2214.7134,-1150.4315,1025.7969))
			{   // Interior Triad Saida
				if( GetPlayerVirtualWorld(playerid) == 22 )
				{
					SetPlayerPos(playerid,2770.6521,-1628.1273,12.1775);
					GameTextForPlayer(playerid, "~w~Los Santos", 5000, 1);
					PlayerInfo[playerid][pInt] = 0;
					SetPlayerInterior(playerid, 0);
					SetPlayerVirtualWorld(playerid, 0);
				}
			}

//======= GI entrada ================
			else if (PlayerToPoint(3, playerid,1056.0706,1911.2906,10.8203))
			{//GI entrada
				SetPlayerPos(playerid,-69.0297,1354.1414,1080.2109);
				GameTextForPlayer(playerid, "~w~HQ GI", 5000, 1);
				PlayerInfo[playerid][pInt] = 6;
				SetPlayerInterior(playerid,6);
				storeexit[playerid] = 23;
			}
			else if (PlayerToPoint(2, playerid,-69.0297,1354.1414,1080.2109))
			{
			//GI saida
				if(storeexit[playerid] == 23)
				{
					SetPlayerPos(playerid,1056.0706,1911.2906,10.8203);
					GameTextForPlayer(playerid, "~w~San Fierro", 5000, 1);
					PlayerInfo[playerid][pInt] = 0;
					SetPlayerInterior(playerid,0);
					storeexit[playerid] = 0;
				}
			}
//================================================================

			else if(PlayerToPoint(2, playerid,1684.5236,-1343.3313,17.4368))
			{
			    SetPlayerVirtualWorld(playerid, 0);
   				SetPlayerInterior(playerid,10);
				SetPlayerPos(playerid,246.4452,108.4379,1003.2188);
				PlayerInfo[playerid][pInt] = 10;
				GameTextForPlayer(playerid, "~w~HQ Policia Civil", 5000, 3);
			}
			else if(PlayerToPoint(2, playerid,210.5386,267.9687,270.4615))
			{
		        SetPlayerInterior(playerid,0);
		        PlayerInfo[playerid][pInt] = 0;
				SetPlayerPos(playerid,1687.9614,-1255.4989,14.8064);
			}

			else if(PlayerToPoint(2, playerid, 1650.6134, -1351.0118, 17.4295))
			{
				SetPlayerPos(playerid, 1672.1484, -1334.3336, 158.4766);
			}
			else if(PlayerToPoint(1.2, playerid, 1672.1484, -1334.3336, 158.4766))
			{
				SetPlayerPos(playerid, 1650.6134, -1351.0118, 17.4295);
			}

			else if(PlayerToPoint(2, playerid, 1792.5092, -1805.4843, 44.6360))
			{
				SetPlayerPos(playerid, 1781.4991, -1768.8246, 13.5433);
			}
			else if(PlayerToPoint(1.2, playerid, 1781.4991, -1768.8246, 13.5433))
			{
				SetPlayerPos(playerid, 1792.5092, -1805.4843, 44.6360);
			}

			else if(PlayerToPoint(2, playerid, 857.8478,-1620.2488,28.0000))
			{
				SetPlayerPos(playerid, 854.5922,-1631.0056,13.5547);
			}
			else if(PlayerToPoint(1.2, playerid, 854.5922,-1631.0056,13.5547))
			{
				SetPlayerPos(playerid, 857.8478,-1620.2488,28.0000);
			}

// CASINHAS da P.R.F

			// Casinha 1
			else if(PlayerToPoint(0.7, playerid,1397.7185,-1797.1010,13.5469)) {
				if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid,1397.7185,-1795.1010,13.5469);
			}
			else if(PlayerToPoint(0.8, playerid,1397.7185,-1795.1010,13.5469))SetPlayerPos(playerid,1397.7185,-1797.1010,13.5469);
			// Casinha 2
			else if(PlayerToPoint(0.7, playerid,2030.7540,-1760.8278,13.5469)) {
                if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid,2032.7944,-1760.7570,13.5469);
			}
			else if(PlayerToPoint(0.8, playerid,2032.7944,-1760.7570,13.5469))SetPlayerPos(playerid,2030.7540,-1760.8278,13.5469);
			// Casinha 3
			else if(PlayerToPoint(0.7, playerid,1915.6649,-1452.4265,13.5469)) {
                if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid,1913.4480,-1452.6014,13.5469);
			}
			else if(PlayerToPoint(0.8, playerid,1913.4480,-1452.6014,13.5469))SetPlayerPos(playerid,1915.6649,-1452.4265,13.5469);
			// Casinha 4
			else if(PlayerToPoint(0.7, playerid,1240.2002,-1409.2941,13.0107)) {
                if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid,1242.0645,-1409.2439,13.0106);
			}
			else if(PlayerToPoint(0.8, playerid,1242.0645,-1409.2439,13.0106))SetPlayerPos(playerid,1240.2002,-1409.2941,13.0107);
			// Casinha 5
			else if(PlayerToPoint(0.7, playerid,1225.1102,-1391.8157,13.2337)) {
                if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid,1223.1981,-1391.9094,13.2449);
			}
			else if(PlayerToPoint(0.8, playerid,1223.1981,-1391.9094,13.2449))SetPlayerPos(playerid,1225.1102,-1391.8157,13.2337);
			// Casinha 6
            else if(PlayerToPoint(0.8, playerid, 926.2419, -1657.1335, 13.5469)) {
				if(GetPlayerOrg(playerid) != 16 and !IsACop(playerid))return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não é um agente da P.R.F ou um policial!");
				SetPlayerPos(playerid, 926.3598, -1655.6875, 13.5469);
			}
			else if(PlayerToPoint(0.8, playerid, 926.3598, -1655.6875, 13.5469))SetPlayerPos(playerid, 926.2419, -1657.1335, 13.5469);

//----------------------------------

			else if (PlayerToPoint(1, playerid,1570.3828,-1333.8882,16.4844))
			{
	    		SetPlayerPos(playerid, 1545.0068,-1366.5094,327.2868);
			}

			else if(PlayerToPoint(3, playerid,1554.9537,-1675.6584,16.1953))
	        {//Departamento de Policia Los Santos
		    	GameTextForPlayer(playerid, "~w~Departamento da Policia Militar", 5000, 1);
		    	SetPlayerInterior(playerid, 6);
		    	SetPlayerVirtualWorld(playerid, 0);
		    //	localizardppm[playerid] = 1;
		    	storeexit[playerid] = 66;
		    	SetPlayerPos(playerid,246.5878,62.7877,1003.6406);
		    	PlayerInfo[playerid][pInt] = 6;
	        }

//=-=-=-=-=-=-=-=-=| HOTEL |=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=<|
    		else if (PlayerToPoint(3, playerid,2233.2659,-1159.8256,25.8906))
			{//Hotel entrada
				SetPlayerPos(playerid, 2214.7134,-1150.4315,1025.7969);
				GameTextForPlayer(playerid, "~w~Hotel",5000,1);
				SetPlayerInterior(playerid,15);
				SetPlayerFacingAngle(playerid, 0);
				PlayerInfo[playerid][pInt] = 15;
				SetPlayerVirtualWorld(playerid, 0);
			}
			else if (PlayerToPoint(3, playerid,2212.6235,-1150.4385,1025.7969))
			{//Hotel entrada(dentro da porta)
				SetPlayerPos(playerid, 2214.7134,-1150.4315,1025.7969);
				GameTextForPlayer(playerid, "~w~Hotel",5000,1);
				SetPlayerInterior(playerid,15);
				SetPlayerFacingAngle(playerid, 0);
				PlayerInfo[playerid][pInt] = 15;
				SetPlayerVirtualWorld(playerid, 0);
			}
//=-=-=-=-=-=-=-=-=| HQ'S DAS ORGANIZAÇÕES |=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=<|
            else if (PlayerToPoint(3, playerid,2232.2180,-1458.5508,24.0173))
			{//entrada Seville Boulevard LS
                SetPlayerPos(playerid, -2171.3071,645.2919,1057.5938);
                GameTextForPlayer(playerid, "~y~HQ Seville Boulevard",5000,1);
                SetPlayerInterior(playerid,1);
                SetPlayerFacingAngle(playerid, 0);
                PlayerInfo[playerid][pInt] = 1;
                storeexit[playerid] = 21;
                SetPlayerVirtualWorld(playerid, 0);
            }
            else if (PlayerToPoint(3, playerid,328.0614,-1512.2689,36.0325))
			{//BOPE LS entrada
                SetPlayerPos(playerid, 238.7052,139.3275,1003.0234);
                GameTextForPlayer(playerid, "~w~DP BOPE-LS",5000,1);
                SetPlayerInterior(playerid,3);
                SetPlayerFacingAngle(playerid, 0);
                PlayerInfo[playerid][pInt] = 3;
                SetPlayerVirtualWorld(playerid, 1);
                storeexit[playerid] = 2;
            }
            else if (PlayerToPoint(3, playerid,865.3195, -1634.3951, 14.9297))
			{//PF entrada
                SetPlayerPos(playerid, 238.7052,139.3275,1003.0234);
                GameTextForPlayer(playerid, "~w~DP Policia Federal",5000,1);
                SetPlayerInterior(playerid,3);
                SetPlayerFacingAngle(playerid, 0);
                PlayerInfo[playerid][pInt] = 3;
                SetPlayerVirtualWorld(playerid, 2);
                storeexit[playerid] = 11;
            }

            else if (PlayerToPoint(3, playerid,2495.3481,-1691.1355,14.7656))
			{//HQ Groove Street entrada
                SetPlayerPos(playerid,2496.0061,-1693.5201,1014.7422);
                GameTextForPlayer(playerid, "~g~Groove Street HQ",5000,1);
                SetPlayerInterior(playerid,3);
                SetPlayerFacingAngle(playerid, 181);
                PlayerInfo[playerid][pInt] = 3;
                storeexit[playerid] = 14;
                SetPlayerVirtualWorld(playerid, 0);
            }
	        else if (PlayerToPoint(3, playerid,2808.3562,-1176.4606,25.3687))
			{//HQ VAGOS
                SetPlayerPos(playerid,295.1389,1474.4699,1080.5198);
                GameTextForPlayer(playerid, "~w~HQ Los Vagos",5000,1);
                SetPlayerInterior(playerid,15);
                SetPlayerFacingAngle(playerid, 0);
                PlayerInfo[playerid][pInt] = 15;
                storeexit[playerid] = 18;
                SetPlayerVirtualWorld(playerid, 0);
            }

            else if(PlayerToPoint(1.0, playerid, 2281.2393,-2364.8765,13.5469))
			{//entrada HQ HITMANS
                GameTextForPlayer(playerid, "~w~HQ Hitmans", 5000, 1);
                SetPlayerInterior(playerid, 6);
                SetPlayerPos(playerid,343.7183,304.9376,999.1484);
                PlayerInfo[playerid][pInt] = 6;
                SetPlayerVirtualWorld(playerid, 0);
            }
            /* 								Bares   					        */
            else if (PlayerToPoint(2, playerid,1044.2007,-1291.3794,13.7769))
			{
                SetPlayerPos(playerid,501.8770,-67.7092,998.7578);
                GameTextForPlayer(playerid, "~r~Bar ",5000,1);
                SetPlayerInterior(playerid,11);
                SetPlayerFacingAngle(playerid, 178.1566);
                barexit[playerid] = 2;
                PlayerInfo[playerid][pInt] = 11;
                SetPlayerVirtualWorld(playerid, 1);
            }
            else if (PlayerToPoint(2, playerid,776.4116,-1036.1841,24.2753))
			{
                SetPlayerPos(playerid,501.8770,-67.7092,998.7578);
                GameTextForPlayer(playerid, "~r~Bar ",5000,1);
                SetPlayerInterior(playerid,11);
                SetPlayerFacingAngle(playerid, 178.1566);
                barexit[playerid] = 3;
                PlayerInfo[playerid][pInt] = 11;
                SetPlayerVirtualWorld(playerid, 2);
            }
            else if (PlayerToPoint(2, playerid,2354.3938,-1511.7820,24.0000))
			{
                SetPlayerPos(playerid,501.8770,-67.7092,998.7578);
                GameTextForPlayer(playerid, "~r~Bar ",5000,1);
                SetPlayerInterior(playerid,11);
                SetPlayerFacingAngle(playerid, 178.1566);
                barexit[playerid] = 4;
                PlayerInfo[playerid][pInt] = 11;
                SetPlayerVirtualWorld(playerid, 3);
            }
            else if (PlayerToPoint(2, playerid,2850.9463,-1532.4783,11.0991))
			{
                SetPlayerPos(playerid,501.8770,-67.7092,998.7578);
                GameTextForPlayer(playerid, "~r~Bar ",5000,1);
                SetPlayerInterior(playerid,11);
                SetPlayerFacingAngle(playerid, 178.1566);
                barexit[playerid] = 5;
                PlayerInfo[playerid][pInt] = 11;
                SetPlayerVirtualWorld(playerid, 4);
			}
			/* 						HQ's de Organizações					*/
			else if (PlayerToPoint(3, playerid, 475.5468,-1501.6121,20.5402)) {   /*		[Entrada] Máfia Cosa Nostra			*/

				SetPlayerPos(playerid, 1299.14, -794.77, 1084.00);
				GameTextForPlayer(playerid, "~w~HQ Mafia Cosa Nostra", 5000, 1);
				PlayerInfo[playerid][pInt] = 5;
				SetPlayerInterior(playerid, 5);
				storeexit[playerid] = 24;
			}
			else if (PlayerToPoint(3, playerid, 1299.14, -794.77, 1084.00)) {	/*		[Saída] Máfia Cosa Nostra			*/

				if (storeexit[playerid] == 24) {

					SetPlayerPos(playerid, 475.5468,-1501.6121,20.5402);
					GameTextForPlayer(playerid, "~w~Los Santos", 5000, 1);
					PlayerInfo[playerid][pInt] = 0;
					SetPlayerInterior(playerid, 0);
					storeexit[playerid] = 0;
				}
			}
			return true;
}
	
