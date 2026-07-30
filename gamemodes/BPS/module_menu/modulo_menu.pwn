

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Modulo: Menu de configurações
						|    ____  |  |   |        \_____    /                          
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Desenvolvedor do módulo)
						|_________/   |___|        \_________/                                  Descrição: Sistema de menu de configurações gerais


		____________________________________________________________________________________________________________________________________________*/


// ---------------------------------------- Loja de cash ----------------------------------------

enum dCash
{
	// Sócio Bronze
	Cash_SocioComum,

    // Sócio Diamante
	Cash_SocioPower,

    // Sócio Platina
	Cash_SocioSupreme,

    // Sócio Ultimate
	Cash_SocioExtreme,
	Cash_SocioExtreme3,
	Cash_SocioExtreme6,
	Cash_SocioExtreme12,

    // Itens (Geral)
    Cash_UltraRaro,
	Cash_SuperRaro,
	Cash_RaroComum,
	Cash_SacolaTheus,
	Cash_LimparPrisoes,
	Cash_Advogados,
	Cash_NomeVeh,
	Cash_GradePortao,
	Cash_JetPack,
	Cash_Nick,
	Cash_Skate,
	Cash_OrgVip,
	Cash_Paleta,
	Cash_Portao,
	Cash_Loot,
	Cash_Celular,
	Cash_KD,
	Cash_Refinadora,
	Cash_SairPrisao,
	Cash_Procurado,
	Cash_Spawn,
	Cash_RespawnCarros,
	Cash_Blindar,
	Cash_RepararVeiculo,
	Cash_Gasolina,
}

enum CashEnum
{
	Cash_Nome[128],
	Cash_Id,
	Cash_Custo,
}

new CashInfo[][CashEnum] =
{

	//        NOME                      			ID                          CUSTO
	{"1 mês(es) de {84C9BA}Sócio Comum", 			Cash_SocioComum, 			5000},

	{"1 mês(es) de {702CBE}Sócio Power", 			Cash_SocioPower,			30000},

	{"1 mês(es) de {6CC966}Sócio Supreme", 			Cash_SocioSupreme,			40000},

	{"1 mês(es) de {972639}Sócio Extreme", 			Cash_SocioExtreme,			60000},
	{"3 mês(es) de {972639}Sócio Extreme", 			Cash_SocioExtreme,			170000},
	{"6 mês(es) de {972639}Sócio Extreme", 			Cash_SocioExtreme,			320000},
	{"12 mês(es) de {972639}Sócio Extreme", 		Cash_SocioExtreme,			600000},

    
	{"{EBE9E9}Hydra",								Cash_UltraRaro,				750000},
	{"{FAEE6B}Aureola de Anjo",						Cash_SuperRaro,				22000},
	{"{E856CB}Pista de Dança",						Cash_RaroComum, 			25000},
	{"{419DEF}TOP {995C0B}Escada de Madeira",		Cash_SacolaTheus, 			36000},
	
    {"{00FF00}(PROMO) Limpar Prisões",  			Cash_LimparPrisoes,	 		30000},
    {"Pontos de Advogado (10)", 					Cash_Advogados,		 		2000},
    {"Grade Classica",								Cash_NomeVeh,		 		2500},
    {"Grades de Portao",	  						Cash_GradePortao,	 		5000},
    {"JetPack (Permanente)", 						Cash_JetPack, 				16999},
    {"Trocar de nick", 								Cash_Nick,    			    15000},
    {"Skate", 										Cash_Skate,    				4999},
    {"Ativar ORG-VIP", 								Cash_OrgVip, 				9000},
    {"{FFFFFF}Paleta {5D8CCF}(Strong Blue)",		Cash_Paleta,    			4900},
    {"{CF8C27}Parede de Dojo (decoração)",			Cash_Portao,    			8000},
    {"{00FF00}(PROMO) {546FE6}Bau Gift (Blue)",		Cash_Loot,    				3100},
    {"Número de Celular {00FF00}(da unidade)",		Cash_Celular,    			5000},
    {"Resetar K/D", 								Cash_KD,    				10000},
	{"Refinadora de Acessórios",					Cash_Refinadora, 			3000},
	{"Sair da Prisão", 			    				Cash_SairPrisao, 			710},
	{"Limpar procurado", 							Cash_Procurado, 			565},
	{"Ir para HQ", 									Cash_Spawn, 				400},
	{"Respawn carros da HQ", 						Cash_RespawnCarros, 		425},
	{"Blindar carro", 								Cash_Blindar, 				170},
	{"Reparar Veículo", 							Cash_RepararVeiculo,		100},
	{"Encher o tanque", 							Cash_Gasolina, 				100}
};

new PlayerCashId[MAX_PLAYERS];
new Cash_Unidades[25];
new comprouNumeroRecente;

new Ouros_Unidades[3];

// -------------------------------------------------------------------

stock NumeroCelularLoja(numeroAtual)
{
	switch (numeroAtual)
	{
	    case 111, 135, 212, 222, 321, 350, 400, 333, 444, 555, 599, 800, 888, 1000, 1221:
		{
		    numeroAtual += 1;
			return NumeroCelularLoja(numeroAtual), false;
		}
		default: numeroAtual += 1;
 	}

 	Cash_Unidades[15] = numeroAtual;

 	Log::("numeroCelular", "Compraram um número na loja ouros e o número mudou para %d.", numeroAtual);

	return true;
}

// -------------------------------------------------------------------

CMD:desligarcel(playerid) return pc_cmd_menu(playerid);
CMD:pacifico(playerid) return pc_cmd_menu(playerid);
CMD:menuvip(playerid) return pc_cmd_menu(playerid);
CMD:lojacash(playerid) return pc_cmd_menu(playerid);
CMD:menucash(playerid) return pc_cmd_menu(playerid);
CMD:trocaremail(playerid) return pc_cmd_menu(playerid);
CMD:menucheater(playerid) return pc_cmd_menu(playerid);

CMD:menu(playerid)
{
	if (!playerLogado[playerid]) return SendClientMessage(playerid, -1, "Você não está logado no servidor.");

	showDialogMenuPlayer(playerid);

	return true;
}

stock showDialogMenuPlayer(playerid)
{
	new string[128];

	MEGAString[0] = EOS;

	strcat(MEGAString, "Tipo do menu\tNome do menu\n");

	format(string, sizeof string, "{7D8084}Menu do jogador\t{DBDCE0}Configurações\n");
    strcat(MEGAString, string);
    format(string, sizeof string, "{7D8084}Menu Vip/Sócio\t{DBDCE0}Configurações\n");
    strcat(MEGAString, string);
    format(string, sizeof string, "{7D8084}Menu de compras\t{DBDCE0}Loja de Cash\n");
    strcat(MEGAString, string);
    
    if (PlayerInfo[playerid][pAdmin] >= 3000)
	{
    	format(string, sizeof string, "{00FF00}Menu do conselho\t{DBDCE0}Configurações\n");
    	strcat(MEGAString, string);
	}

	format(string, sizeof string, "Menu principal de %s", PlayerName[playerid]);

	ShowPlayerDialog(playerid, 1950, DIALOG_STYLE_TABLIST_HEADERS, string, MEGAString, "Acessar", "Cancelar");
}

stock showDialogMenuConfig(playerid)
{
	new
		string[128],
		infosHit[32],
		infosPacifico[21],
		infosMsgMorro[21],
		infosAutoCaixinha[21]
	;

	if (PlayerInfo[playerid][pHitSound][0] == 1 && PlayerInfo[playerid][pHitSound][1] == 0) infosHit = "{00FF00}Acertar tiros";
	else if (PlayerInfo[playerid][pHitSound][0] == 0 && PlayerInfo[playerid][pHitSound][1] == 1) infosHit = "{00FF00}Levar tiros";
	else if (PlayerInfo[playerid][pHitSound][0] == 1 && PlayerInfo[playerid][pHitSound][1] == 1) infosHit = "{00FF00}Acertar e levar tiros";
	else if (PlayerInfo[playerid][pHitSound][0] == 0 && PlayerInfo[playerid][pHitSound][1] == 0) infosHit = "{FF0000}Desativado";

	if (PlayerInfo[playerid][pPacifico]) infosPacifico = "{00FF00}Ativado";
	else if (!PlayerInfo[playerid][pPacifico]) infosPacifico = "{FF0000}Desativado";
	
	if (PlayerInfo[playerid][pChatMorro]) infosMsgMorro = "{00FF00}Ativada";
	else if (!PlayerInfo[playerid][pChatMorro]) infosMsgMorro = "{FF0000}Desativada";
	
	if (PlayerInfo[playerid][pAutoCaixinha] && PlayerInfo[playerid][pVIP] > 7) infosAutoCaixinha = "{00FF00}Ativada";
	else infosAutoCaixinha = "{FF0000}Desativada";

	MEGAString[0] = EOS;

 	format(string, 128, "{7D8084}Ouvir o sino de dano ao:\t%s\n", infosHit);
   	strcat(MEGAString, string);
 	format(string, 128, "{7D8084}Modo pacifico (anti-dm):\t%s\n", infosPacifico);
	strcat(MEGAString, string);
	format(string, 128, "{7D8084}Mensagens da guerra morro:\t%s\n", infosMsgMorro);
	strcat(MEGAString, string);
	format(string, 128, "{7D8084}Pegar caixinha automaticamente:\t%s\n", infosAutoCaixinha);
	strcat(MEGAString, string);
   	strcat(MEGAString, "{7D8084}Modificar meu: \t{DBDCE0}E-mail\n");
   	strcat(MEGAString, "{7D8084}Modificar minha: \t{DBDCE0}Senha\n");

	ShowPlayerDialog(playerid, 1951, DIALOG_STYLE_TABLIST, "Menu do jogador", MEGAString, "Modificar", "Retornar");
}

stock showDialogMenuVIPConfig(playerid)
{
	new
		string[128],
		infosCelOff[21],
		infosChatvOff[21]
	;

	if (!PhoneOnline[playerid]) infosCelOff = "{00FF00}Ativado";
	else if (PhoneOnline[playerid]) infosCelOff = "{FF0000}Desativado";
	
	if (PlayerInfo[playerid][pChatVip]) infosChatvOff = "{00FF00}Ativado";
	else if (!PlayerInfo[playerid][pChatVip]) infosChatvOff = "{FF0000}Desativado";

	MEGAString[0] = EOS;

 	format(string, 128, "{7D8084}Meu celular: \t{DBDCE0}%s\n", infosCelOff);
   	strcat(MEGAString, string);
 	format(string, 128, "{7D8084}Chat VIP (/v): \t{DBDCE0}%s\n", infosChatvOff);
   	strcat(MEGAString, string);

	ShowPlayerDialog(playerid, 1958, DIALOG_STYLE_TABLIST, "Menu Vip/Sócio", MEGAString, "Modificar", "Retornar");
}

stock showDialogTrocarEmail(playerid)
{
	new string[210 + MAX_PLAYER_NAME];

	MEGAString[0] = EOS;

    format(string, sizeof string,
	"{FFFFFF}Bem vindo {00BFFF}%s{FFFFFF}, digite seu e-mail {00FF00}CORRETAMENTE\n\
	{FFFFFF}Você vai usar ele para recuperar sua senha, não esqueça o e-mail!\n\n", PlayerName[playerid]);
	
	ShowPlayerDialog(playerid, 29, DIALOG_STYLE_INPUT, "E-mail", string, "Confirmar", "");
}

stock showDialogMenuConselho(playerid)
{
	new
		string[128],
		infoPar[32]
	;
	
	if (!PlayerInfo[playerid][pHidePar]) infoPar = "{00FF00}Ativado";
	else if (PlayerInfo[playerid][pHidePar]) infoPar = "{FF0000}Desativado";

	MEGAString[0] = EOS;

 	format(string, 128, "{7D8084}Particular (/par): \t{DBDCE0}%s\n", infoPar);
	strcat(MEGAString, string);
	strcat(MEGAString, "{7D8084}Menu administrativo\t{DBDCE0}Cheater");

	ShowPlayerDialog(playerid, 1959, DIALOG_STYLE_TABLIST, "Menu do diretor/fundador", MEGAString, "Modificar", "Retornar");
}

stock showDialogMenuCheater(playerid)
{
	new string[128];
	new gstring[100];
	format(string, sizeof string, "AdmAviso: O admin %s entrou no menu Cheater.", PlayerName[playerid]);

	if (GetPVarInt(playerid, "NoMenuAC") == 0) AdminChatToAll(COLOR_LIGHTRED, string, 1);

	SetPVarInt(playerid, "NoMenuAC", 1);
	MEGAString[0] = EOS;
	format(gstring, 200, "%s Aibreak ou Teleport\n", CheaterOn(C_AirBreak));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Speed Hack\n", CheaterOn(C_Speed));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s MoneyHack\n", CheaterOn(C_Money));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s State Hack\n", CheaterOn(C_StateHack));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Fly\n", CheaterOn(C_Fly));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Weapon Hack\n", CheaterOn(C_Weapon));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Armour Hack\n", CheaterOn(C_Colete));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Fake Kill\n", CheaterOn(C_FakeKill));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Divulguer\n", CheaterOn(C_DV));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s JoyPad\n", CheaterOn(C_Joy));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Armas Proibidas\n", CheaterOn(C_Armas));
	strcat(MEGAString,gstring);
	format(gstring, 200, "%s Car Smasher\n", CheaterOn(C_CS));
	strcat(MEGAString,gstring);

	ShowPlayerDialog(playerid, 3600, DIALOG_STYLE_LIST, "Configurações do Menu Cheater", MEGAString, "Modificar", "Retornar");
}

// ----------------------------------------------------------------- Loja Cash -----------------------------------------------------------------

stock showDialogCash(playerid)
{
	new string[128];
	
	MEGAString[0] = EOS;

    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Ativar\t{A4CCC3}Sócio Comum\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Ativar\t{DBB960}Sócio Power\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Ativar\t{1EE878}Sócio Supreme\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Ativar\t{DC0139}Sócio Extreme\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Comprar\t{00FF00}Itens\n");
    
    if (PlayerInfo[playerid][pVIP] > 0)
    {
    	format(string, sizeof string, "{74F6F8}Loja Cash » {7D8084}Reembolsar\t{FFFFFF}Meu {%s}%s\n", GetVipColor(playerid), GetRankVIP(playerid));
	    strcat(MEGAString, string);
    }
    else strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Reembolsar\t{FFFFFF}Meu sócio\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Transferir\t{DBDCE0}Cash\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Comprar\t{DBDCE0}Cash\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Beneficios\t{DBDCE0}Cash\n");
    
    strcat(MEGAString, "{74F6F8}Loja Cash » {7D8084}Utilizar\t{DBDCE0}Cupom\n");

	ShowPlayerDialog(playerid, 4252, DIALOG_STYLE_TABLIST, "{00CCFF}Loja de Cash", MEGAString, "Acessar", "Retornar");
}

// comprar Cash

stock OnPlayerRequestBuyCash(playerid, itemid, custo)
{
	SetPVarInt(playerid, "ItemCash", itemid);

	new string[128];

	MEGAString[0] = EOS;

	format(string, sizeof string, "{34CFE7}× Loja Cash » {DBDCE0} Você está comprando o item: {7D8084}%s\n\n", CashInfo[itemid][Cash_Nome]);
	strcat(MEGAString, string);

	format(string, sizeof string, "{7D8084}Custo do item: {DBDCE0}%s {34CFE7}Cash\n\n", FormatMoney(CashInfo[itemid][Cash_Custo]));
	strcat(MEGAString, string);

	if ((PlayerInfo[playerid][pCashVip] - custo) >= 0)
	{
		format(string, sizeof string, "{7D8084}Cash que você possui: {DBDCE0}%s {34CFE7}Cash\n", FormatMoney(PlayerInfo[playerid][pCashVip]));
		strcat(MEGAString, string);
		format(string, sizeof string, "{7D8084}Cash depois da compra: {DBDCE0}%s {34CFE7}Cash\n\n", FormatMoney(PlayerInfo[playerid][pCashVip] - custo));
		strcat(MEGAString, string);
	} else {
		format(string, sizeof string, "{FF0000}Você não tem cash suficientes para fazer essa compra.\n\n", FormatMoney(PlayerInfo[playerid][pCashVip]));
		strcat(MEGAString, string);
	}

    strcat(MEGAString, "{FFFFFF}Para concluir a compra, digite: {00FF00}CONFIRMAR{DBDCE0} (na caixa de texto abaixo)\n\n");

 	strcat(MEGAString, "{FF6347}Observação: {7D8084}Não reembolsamos valores se você se arrepender da compra.\n");

	ShowPlayerDialog(playerid, 9527, DIALOG_STYLE_INPUT, "{34CFE7}Loja Cash: {FFFFFF}Confirmar Compra", MEGAString, "Comprar", "Cancelar");
}

stock OnPlayerBuyCash(playerid, itemid, custo)
{
	if (PlayerInfo[playerid][pCashVip] < custo) return SendClientMessage(playerid, -1, "Você não tem esse valor em cash.");

	new string[165];

	switch (itemid)
	{
		case Cash_SocioComum:
		{
			giveSocioComum(playerid, 1);
		}
		case Cash_SocioPower:
		{
			giveSocioPower(playerid, 1);
		}
		case Cash_SocioSupreme:
		{
			giveSocioSupreme(playerid, 1);
		}
		case Cash_SocioExtreme: giveSocioExtreme(playerid, 1);
		case Cash_SocioExtreme3: giveSocioExtreme(playerid, 3);
		case Cash_SocioExtreme6: giveSocioExtreme(playerid, 6);
		case Cash_SocioExtreme12: giveSocioExtreme(playerid, 12);
		
		case Cash_UltraRaro:
		{
		    if (Cash_Unidades[0] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

			givePlayerItem(playerid, ITEM_TYPE_DRONE, 520, 1, "Hydra", 0, 0); Cash_Unidades[0]--;
        }

        case Cash_SuperRaro:
		{
      		if (Cash_Unidades[1] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

			givePlayerItem(playerid, ITEM_TYPE_BONE, 2992, 1, "Aureola de Anjo"); Cash_Unidades[1]--;
        }

        case Cash_RaroComum:
		{
		    if (Cash_Unidades[2] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

			givePlayerItem(playerid, ITEM_TYPE_TRONCO, 19128, 1, "Pista de Danca"); Cash_Unidades[2]--;
        }

        case Cash_SacolaTheus:
		{
		    if (Cash_Unidades[3] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

            givePlayerItem(playerid, ITEM_TYPE_PORTAO, 10244, 1, "Escada de Madeira"); Cash_Unidades[3]--;
        }
        
        case Cash_LimparPrisoes:
		{
		    if (Cash_Unidades[4] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
		    if (PlayerInfo[playerid][pLimparPrisoes] > 1) return SendClientMessage(playerid, -1, "Você já limpou as prisões da sua conta, só pode 1 vez por conta!");

    		SendClientMessage(playerid, -1, "Parabéns, você agora está com as cadeias resetadas (só pode fazer isso 1 vez por conta).");

            PlayerInfo[playerid][pLimparPrisoes] = 1, PlayerInfo[playerid][pPrisaoAdmin] = 0; Cash_Unidades[4]--;
  		}
  		
  		case Cash_Advogados:
		{
		    if (Cash_Unidades[5] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		    
		    if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

			givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_PONTOS_ADVOGADO, 10, "Pontos de Advogado"); Cash_Unidades[5]--;
		}

		case Cash_NomeVeh:
		{
		    if (Cash_Unidades[6] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");
			
			givePlayerItem(playerid, ITEM_TYPE_PORTAO, 987, 1, "Grade Classica"); Cash_Unidades[6]--;
			
			//givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_NAMEVEH, 1, "Nome no veh. inv."); Cash_Unidades[6]--;
		}

        case Cash_GradePortao:
		{
            if (Cash_Unidades[7] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			givePlayerItem(playerid, ITEM_TYPE_PORTAO, 3475, 1, "Grade de Portao"); Cash_Unidades[7]--;
		}
  		
		case Cash_JetPack:
		{
            if (Cash_Unidades[8] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
            
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

            givePlayerItem(playerid, ITEM_TYPE_JETPACK, 370, 1, "JetPack"); Cash_Unidades[8]--;
		}
		
		case Cash_Nick:
		{
		    if (Cash_Unidades[9] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");
			
            givePlayerItem(playerid, ITEM_TYPE_NICK, 19792, 1, "Troca de Nick"); Cash_Unidades[9]--;
		}
		
		case Cash_Skate:
		{
            if (Cash_Unidades[10] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
            
            if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");
            
			guardarSkate(playerid); Cash_Unidades[10]--;
		}
		
		case Cash_OrgVip:
		{
		    if (Cash_Unidades[11] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			new orgid = GetPlayerOrg(playerid);

	        if (orgid < 1 || orgid > 34) return SendClientMessage(playerid, -1, "Você não participa de uma organização.");

			if (CofreOrg[orgid][orgVIP]) return SendClientMessage(playerid, -1, "A organização já está como VIP, aguarde vencer.");

			format(string, sizeof(string), "[Ativar ORG-VIP] %s ativou ORG-VIP na organização: %s", PlayerName[playerid], GetOrgName(orgid));
			server_log("orgvip", string);

			format(string, sizeof(string), "A organização: [%s] é a mais nova ORG VIP do servidor!", GetOrgName(orgid));
			SendClientMessageToAll(COLOR_LIGHTBLUE, string);

			CofreOrg[orgid][orgVIP] = 1, CofreOrg[orgid][orgVIPDate] = getdate() + 30, saveOrg(orgid), Cash_Unidades[11]--;
		}
		
		case Cash_Paleta:
		{
		    if (Cash_Unidades[12] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você não tem mais espaço em seu inventário !");

			givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_PALETA, 1, "Paleta (Strong Blue)", 106, 106); Cash_Unidades[12]--;
        }
		
		case Cash_Portao:
		{
		    if (Cash_Unidades[13] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");

            givePlayerItem(playerid, ITEM_TYPE_PORTAO, 2755, 1, "Parede de Dojo"); Cash_Unidades[13]--;
		}
		
		case Cash_Loot:
		{
            if (Cash_Unidades[14] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço no inventário.");
			
            givePlayerItem(playerid, ITEM_TYPE_BAU, 19058, 1, "Bau Gift (Blue)"); Cash_Unidades[14]--;
		}
		
		case Cash_Celular:
		{
		    if (Cash_Unidades[15] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

		    if (comprouNumeroRecente == Cash_Unidades[15]) return SendClientMessage(playerid, COLOR_LIGHTRED, "Compraram esse número recentemente.");

			comprouNumeroRecente = Cash_Unidades[15];

			format(string, sizeof string, "Numero de celular %d", Cash_Unidades[15]);
			givePlayerItem(playerid, ITEM_TYPE_CELULAR, 18874, 1, string, Cash_Unidades[15]);

			NumeroCelularLoja(Cash_Unidades[15]);
		}
		
		case Cash_KD:
		{
		    if (Cash_Unidades[16] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			PlayerInfo[playerid][pKills] = 0, PlayerInfo[playerid][pDeaths] = 0, Cash_Unidades[16]--;
		}
		
		case Cash_Refinadora:
		{
		    if (Cash_Unidades[17] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço em seu inventário.");

		    givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_REFINADORA, 1, "Refinadora de Acessorios"); Cash_Unidades[17]--;
		}
        
		case Cash_SairPrisao:
		{
		    if (Cash_Unidades[18] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
		    if (PlayerInfo[playerid][pJailed] == 9) return SendClientMessage(playerid, -1, "Você não pode sair da prisão administrativa.");

		    if (!PlayerInfo[playerid][pJailed]) return SendClientMessage(playerid, -1, "Você não está na prisão.");

		    if (PlayerInfo[playerid][pJailTime] > (10*60)) return SendClientMessage(playerid, -1, "O item apenas pode ser utilizado caso você esteje 10 minutos ou menos na prisão.");

            PlayerInfo[playerid][pJailTime] = 0; Cash_Unidades[18]--;
		}
		
		case Cash_Procurado:
		{
		    if (Cash_Unidades[19] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
		    if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço em seu inventário.");

		    givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_PROCURADO, 1, "Limpar procurado"); Cash_Unidades[19]--;
		}

		case Cash_Spawn:
		{
		    if (Cash_Unidades[20] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço em seu inventário.");

		    givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_IRPARAHQ, 1, "Ir para a HQ"); Cash_Unidades[20]--;
		}
		case Cash_RespawnCarros:
		{
		    if (Cash_Unidades[21] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
		    if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço em seu inventário.");

		    givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_RESPAWNORG, 1, "Respawn Carros Org"); Cash_Unidades[21]--;
		}
		
		case Cash_Blindar:
		{
		    if (Cash_Unidades[22] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");
		
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "Você está sem espaço em seu inventário.");

		    givePlayerItem(playerid, ITEM_TYPE_CONSUMIVEL, ITEM_MODEL_REPARARVEH, 1, "Blindar veiculo"); Cash_Unidades[22]--;
		}
		
		case Cash_RepararVeiculo:
		{
		    if (Cash_Unidades[23] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

   			if (!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não está em um veículo.");

			RepairVehicle(GetPlayerVehicleID(playerid)); Cash_Unidades[23]--;
		}
		
		case Cash_Gasolina:
		{
		    if (Cash_Unidades[24] < 1) return SendClientMessage(playerid, COLOR_LIGHTRED, "Acabaram as unidades desse item.");

			if (!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não está em um veículo.");

			VehicleInfo[GetPlayerVehicleID(playerid)][vehicleCombustivel] = 100; Cash_Unidades[24]--;
		}
 	}

 	saveInventory(playerid);
	
	format(string, sizeof string, "(Loja Cash) » {FFFFFF}%s comprou o item {7D8084}%s{FFFFFF} por {00FF00}%s {FFFFFF}cash.", PlayerName[playerid], CashInfo[itemid][Cash_Nome], FormatGrana(custo));
	SendClientMessageToAll(0x34CFE7FF, string);

    PlayerInfo[playerid][pCashVip] -= custo;

	MEGAString[0] = EOS;

	format(string, sizeof string, "{34CFE7}× Loja de Cash: {DBDCE0}Você comprou o item: {7D8084}%s\n\n", CashInfo[itemid][Cash_Nome]);
	strcat(MEGAString, string);

	format(string, sizeof string, "{DBDCE0}Custo do item: {DBDCE0}%s {34CFE7}cash\n", FormatMoney(custo));
	strcat(MEGAString, string);

	format(string, sizeof string, "{DBDCE0}Cash restante: {DBDCE0}%s {34CFE7}cash\n\n", FormatMoney(PlayerInfo[playerid][pCashVip]));
	strcat(MEGAString, string);

	strcat(MEGAString, "{FF6347}Observação: {7D8084}O item que você acaba de comprar não é reembolsavel.\n");

	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{34CFE7}Loja Cash: {FFFFFF}Compra Concluida", MEGAString, "Fechar", "");

	format(string, sizeof string, "CASH: %s comprou o item %s{9ACD32} por %s de cash.", PlayerName[playerid], CashInfo[itemid][Cash_Nome], FormatMoney(custo));
 	AdminChatToAll(COLOR_LIGHTGREEN,string,1);
	server_log("cash", string);
	
	return true;
}
