

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Versão atual: 3.7-9 R3
						|    ____  |  |   |        \_____    /                          dimmy_scarface (Scripter antigo da GameMode)
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Scripter atual da GameMode)
						|_________/   |___|        \_________/                                  Atualizações feitas por ambos (Linha 22880)


		____________________________________________________________________________________________________________________________________________*/


#define 		ACCOUNT_FILE 		"ArquivosBPS/Contas/%s.ini"

stock ShowPlayerConfirmEmail(playerid)
{
	ShowPlayerDialog(playerid, 12405, DIALOG_STYLE_INPUT, "Confirmação de e-mail", "{FFFFFF}Antes de solicitar a troca de senha você deve confirmar seu e-mail primeiro!\n\nDigite abaixo o {00AAFF}e-mail {FFFFFF}que você utiliza em sua conta:", "Confirmar", "Cancelar");
}

stock GenerateCode(playerid)
{
	SetPVarInt(playerid, "change_code", random(10) + gettime());
}

stock CompareEmail(playerid, email[])
{
	new accountFile[95];
	
	format(accountFile, sizeof accountFile, ACCOUNT_FILE, PlayerName[playerid]);
	
	if (!strcmp(email, DOF2_GetString(accountFile, "Email"))) return 1;
	
	return 0;
}

stock ChangeAccountPassword(playerid, newpass[])
{
	new string[200];

	SHA256_PassHash(newpass, "78sdjs86d2h", PlayerInfo[playerid][pKey], 65);
	
	mysql_format(mySQL_Server, string, sizeof string, "UPDATE `player` SET `senha` = '%e' WHERE ID = '%d'", PlayerInfo[playerid][pKey], PlayerInfo[playerid][pID]);
	new Cache:MySQL_Cache = mysql_query(mySQL_Server, string);
	
	cache_delete(MySQL_Cache);
}

stock SendCodeToEmail(playerid)
{
	// Gerar código
    GenerateCode(playerid);
    
	new message[355];
	
	new accountFile[95], pemail[55];

	format(accountFile, sizeof accountFile, ACCOUNT_FILE, PlayerName[playerid]);
	
	format(pemail, sizeof pemail, DOF2_GetString(accountFile, "Email"));

	format(message, sizeof (message), "Olá %s, Você solicitou a troca de senha em sua conta, por favor, digite o seguinte código na caixa de dialog dentro do servidor: %d", PlayerName[playerid], GetPVarInt(playerid, "change_code"));
	
	SendMail(pemail, "suporte@brasilplaystart.com.br", "Brasil Play Start", "Mudanca de senha", message);
}
