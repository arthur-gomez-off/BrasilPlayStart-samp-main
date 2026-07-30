/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2012 - 2016
                             Módulo: Cupom premiado
						 ==========================

\**--------------------------------------------------------------------------**/

#define Pasta_Cupom  ("ArquivosBPS/Cupons/%s.ini")

stock CreateCupom(cupom[], cash, players) {

	new stringCupom[85];
	
	format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);
	
	if (fexist(stringCupom)) return 0;
	
	DOF2_CreateFile(stringCupom);
	
	DOF2_SetInt(stringCupom, "cash", cash);
	DOF2_SetInt(stringCupom, "totalunidades", players);
	DOF2_SetInt(stringCupom, "unidades", players);
	
	for(new x; x < players; x++) {
	
	    new str[75];
	    format(str, sizeof str, "Nick%d", x);
	    DOF2_SetString(stringCupom, str, "Ninguém");
	}
	DOF2_SaveFile();
	
	return 1;
}

stock IsValidCupom(cupom[]) {

	new stringCupom[85];

	format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);

	if (fexist(stringCupom)) return 1;
	
	return 0;
}

stock CountCupomUnidades(cupom[]) {

	new stringCupom[85];

	format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);

	if (!fexist(stringCupom)) return 0;

	return DOF2_GetInt(stringCupom, "unidades");
}

stock IsValidCupomForPlayer(playerid, cupom[]) {

	new stringCupom[85];

	format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);

	if (!fexist(stringCupom)) return 0;

	new players = DOF2_GetInt(stringCupom, "totalunidades");

	for(new x; x < players; x++) {
	
	    new str[75];
	    format(str, sizeof str, "Nick%d", x);
	    
	    if (!strcmp(PlayerName[playerid], DOF2_GetString(stringCupom, str))) {
	        return 0;
	    }
	}

	return 1;
}

stock ShowPlayerDialogCupom(playerid) {

	ShowPlayerDialog(playerid, 77, DIALOG_STYLE_INPUT, " Ativação do seu Cupom",
	"{FFFFFF}* Digite abaixo o código do seu cupom premiado:\n\n\
	{FF4400}OBS: {CCCCCC}Cupons que já foram resgatados na sua conta, não serão aceitos.",
	"Resgatar", "Voltar");
}


stock GiveCupomForPlayer(playerid, cupom[]) {

	new stringCupom[128];

	format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);

	new cash = DOF2_GetInt(stringCupom, "cash");
	new players = DOF2_GetInt(stringCupom, "unidades");

	DOF2_SetInt(stringCupom, "unidades", players - 1);
	DOF2_SaveFile();

	PlayerInfo[playerid][pCashVip] += cash;

	format(stringCupom, sizeof stringCupom, "\n\n\n{FFFFFF}Olá {00CCFF}%s{FFFFFF}, você resgatou um {99FFFF}Cupom Premiado {FFFFFF}com {00FF00}+%s {FFFFFF}de cash.\n\n\n", PlayerName[playerid], FormatGrana(cash));
	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "Recebimento de Cupom", stringCupom, "Entendido", "");

	format(stringCupom, sizeof stringCupom, "(Cupom Premiado) » {FFFFFF}%s resgatou um cupom e ganhou {00FF00}+%s{FFFFFF} cash.", PlayerName[playerid], FormatGrana(cash));
	SendClientMessageToAll(0x99FFFFFF, stringCupom);
	server_log("cupom", stringCupom);

    format(stringCupom, sizeof stringCupom, Pasta_Cupom, cupom);

    players = DOF2_GetInt(stringCupom, "totalunidades");

	for(new x; x < players; x++) {

	    new str[75];
	    format(str, sizeof str, "Nick%d", x);

	    if (!strcmp("Ninguém", DOF2_GetString(stringCupom, str))) {
            DOF2_SetString(stringCupom, str, PlayerName[playerid]);
            DOF2_SaveFile();
			return 1;
	    }
	}
	return 0;
}

CMD:criarcupombpszt(playerid, params[]) {

	new setcupom[75], setcash, setplayers;
	
	if (sscanf(params, "s[75]dd", setcupom, setplayers, setcash)) {
	    SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /criarcupom [CUPOM] [Unidades] [Cash]");
	    return 1;
	}
	
	if(PlayerInfo[playerid][pAdmin] < 3002)
	    return SendClientMessage(playerid, -1, "Voce não pode usar este comando");
	
	if (setcash < 1 or setcash > 2500) {
	    return SendClientMessage(playerid, -1, "Cash entre 1 - 2.500 !");
	}
	
	if (setplayers < 1 or setplayers > 50) {
	    return SendClientMessage(playerid, -1, "Unidades entre 1 - 50 !");
	}
	
	if (strlen(setcupom) < 5 or strlen(setcupom) > 45) {
	    return SendClientMessage(playerid, -1, "Tamanho do cupom de 5 - 45 caracteres !");
	}
	
	if (CreateCupom(setcupom, setcash, setplayers)) {
	
	    new string[128];
	    format(string, sizeof string, "* Você criou o cupom: %s, %d pessoas podem ativar %d de cash!", setcupom, setplayers, setcash);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
		
		format(string, sizeof string, "* %s criou o cupom %s, %d unidades e %d cash.", PlayerName[playerid], setcupom, setplayers, setcash);
		server_log("cupom", string);
	    
	} else {
	    SendClientMessage(playerid, -1, " Houve um erro ao criar o cupom premiado !");
	}

	return 1;
}


