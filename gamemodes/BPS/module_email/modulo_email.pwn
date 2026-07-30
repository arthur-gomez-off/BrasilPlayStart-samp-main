/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2012 - 2016
                             Módulo: E-mail
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_PLAYER_CAIXA_ENTRADA  (25)
#define MAX_PREV_MENSAGEM         (15)

stock ShowPlayerEmailDialog(playerid) {

	new string_count = CountPlayerInboxUnread(PlayerName[playerid]);
	
	if (string_count) {
	    new string_email[144];
		format(string_email, sizeof (string_email),
		"Opção\tNovas mensagens\n\
		Abrir Caixa de entrada\t{00FF00}%d\n\
		Abrir Caixa de envio\n\
		Enviar e-mail\n\
		Sair", string_count);
		ShowPlayerDialog(playerid, 360, DIALOG_STYLE_TABLIST_HEADERS, "Escolha uma opção", string_email, "Selecionar", "Fechar");
	} else {
	    ShowPlayerDialog(playerid, 360, DIALOG_STYLE_LIST, "Escolha uma opção", "Abrir Caixa de entrada\nAbrir Caixa de envio\nEnviar e-mail\nSair", "Selecionar", "Fechar");
	}
}

stock CountPlayerInbox(nickname[])
{
	new Cache:serverCache;
	new query[75];
	
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `para` = '%s' LIMIT %d", nickname, MAX_PLAYER_CAIXA_ENTRADA + 1);
	serverCache = mysql_query(mySQL_Server, query);
	
	new row_count;
	cache_get_row_count(row_count);
	
	cache_delete(serverCache);
	
	return row_count;
}

stock CountPlayerInboxUnread(nickname[])
{
	new Cache:serverCache;
	new query[100];
	
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `para` = '%s' AND `lido` = '0' LIMIT %d", nickname, MAX_PLAYER_CAIXA_ENTRADA + 1);
	serverCache = mysql_query(mySQL_Server, query);
	
	new row_count;
	cache_get_row_count(row_count);
	
	cache_delete(serverCache);

	return row_count;
}

stock SendEmailToNick(remetente[], nickname[], message[]) {

	new query[456];
	mysql_format(mySQL_Server, query, sizeof query, "INSERT INTO email (`de`,`para`,`mensagem`,`data`) VALUES ('%s','%s','%s',CURRENT_TIMESTAMP())", remetente, nickname, message);
	mysql_tquery(mySQL_Server, query);
	
	SendNickMessage(nickname, "[{AAFFFF}E-mail Recebido{F5DEB3}] Você acaba de receber um e-mail, verifique sua caixa de entrada usando /email!", 0xF5DEB3FF);
}

serverCallback: ListPlayerInbox(playerid)
{
	new Cache:serverCache;
	new listitem;
	new query[255];
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `para` = '%s' LIMIT %d", PlayerName[playerid], MAX_PLAYER_CAIXA_ENTRADA + 1);
	serverCache = mysql_query(mySQL_Server, query);

	new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    MEGAString[0] = EOS;
	
	    new string[128];
	
	    strcat(MEGAString, "Remetente\tData\tMensagem\n");
	
	    for(new email; email != row_count; email++)
		{
	        new lido_email;
	        new id_player;
	    
	        cache_get_value_name_int(email, "lido", lido_email);
	        cache_get_value_name_int(email, "id", id_player);
	    
	        cache_get_value_name(email, "de", query);
	        format(string, sizeof string, "%s%02d. %s\t", lido_email ? ("") : ("{AAFFFF}"), email + 1, query);
	        strcat(MEGAString, string);

	        cache_get_value_name(email, "data", query);
	        format(string, sizeof string, "%s%s\t", lido_email ? ("") : ("{AAFFFF}"), query);
	        strcat(MEGAString, string);
	        
	        cache_get_value_name(email, "mensagem", query);
	        if (strlen(query) > MAX_PREV_MENSAGEM) {
	            strdel(query, MAX_PREV_MENSAGEM, 255);
	            strins(query, " [...]", MAX_PREV_MENSAGEM);
	        }
	        format(string, sizeof string, "%s%s\n", lido_email ? ("") : ("{AAFFFF}"), query);
	        strcat(MEGAString, string);
	        
	        InfoPlayers[playerid][listitem] = id_player;
	        listitem++;
	    }
	    
		format(string, sizeof string, "{F5DEB3}Mensagens em sua caixa de entrada: {FFFFFF}%d/%d", row_count, MAX_PLAYER_CAIXA_ENTRADA);
	    ShowPlayerDialog(playerid, 361, DIALOG_STYLE_TABLIST_HEADERS, string, MEGAString, "Selecionar", "Voltar");
	
	} else {
	    ShowPlayerDialog(playerid, 362, DIALOG_STYLE_MSGBOX, " ", "\n\t{FF5500}SUA CAIXA DE ENTRADA ESTÁ VAZIA\n", "Voltar", "");
	}

	cache_delete(serverCache);
}

serverCallback: ListPlayerOutbox(playerid)
{
	new Cache:serverCache;
	new count;
	new listitem;
	new query[255];
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `de` = '%s' LIMIT %d", PlayerName[playerid], MAX_PLAYER_CAIXA_ENTRADA + 1);
	serverCache = mysql_query(mySQL_Server, query);

	new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    MEGAString[0] = EOS;

	    new string[128];

	    strcat(MEGAString, "Enviou para\tData\tMensagem\n");

	    for(new email; email != count; email++)
		{
		    new lido_email;
		    new id_player;
		
            cache_get_value_name_int(email, "lido", lido_email);
            cache_get_value_name_int(email, "id", id_player);

	        cache_get_value_name(email, "para", query);
	        format(string, sizeof string, "%s%02d. %s\t", lido_email ? ("") : ("{AAFFFF}"), email + 1, query);
	        strcat(MEGAString, string);

	        cache_get_value_name(email, "data", query);
	        format(string, sizeof string, "%s%s\t", lido_email ? ("") : ("{AAFFFF}"), query);
	        strcat(MEGAString, string);

	        cache_get_value_name(email, "mensagem", query);
	        if (strlen(query) > MAX_PREV_MENSAGEM) {
	            strdel(query, MAX_PREV_MENSAGEM, 255);
	            strins(query, " [...]", MAX_PREV_MENSAGEM);
	        }
	        format(string, sizeof string, "%s%s\n", lido_email ? ("") : ("{AAFFFF}"), query);
	        strcat(MEGAString, string);
	        
	        InfoPlayers[playerid][listitem] = id_player;
	        listitem++;
	    }
	    ShowPlayerDialog(playerid, 363, DIALOG_STYLE_TABLIST_HEADERS, "Ultimos e-mails enviados", MEGAString, "Selecionar", "Voltar");

	} else {
	    ShowPlayerDialog(playerid, 362, DIALOG_STYLE_MSGBOX, " ", "\n\t{FF5500}SUA CAIXA DE ENVIO ESTÁ VAZIA\n", "Voltar", "");
	}

	cache_delete(serverCache);
}

stock ShowPlayerEmail(playerid, index)
{
	new Cache:serverCache;
	new query[255];
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `id` = '%d'", index);
	serverCache = mysql_query(mySQL_Server, query);

	new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    MEGAString[0] = EOS;

	    new string[255];

        strcat(MEGAString, "* E-mail que você recebeu:\n\n");
	    cache_get_value_name(0, "de", query);
	    format(string, sizeof string, "{F5DEB3}* Remetente: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);
	    SetPVarString(playerid, "emailUser", query);

	    cache_get_value_name(0, "data", query);
	    format(string, sizeof string, "{F5DEB3}* Data do envio: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);

	    cache_get_value_name(0, "mensagem", query);

        if (strlen(query) > 75) {

			new posSpace = strfind(query, " ", true, 74);

            if (posSpace != -1) {

				strins(query, "\n", posSpace);
            }
        }

	    format(string, sizeof string, "{F5DEB3}* Mensagem: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);

	    ShowPlayerDialog(playerid, 367, DIALOG_STYLE_MSGBOX, "E-mail que você recebeu", MEGAString, "Responder", "Voltar");

	} else {
	    ShowPlayerDialog(playerid, 362, DIALOG_STYLE_MSGBOX, " ", "\n\t{FF5500}NADA CONSTA NESSA MENSAGEM\n", "Voltar", "");
	}

	cache_delete(serverCache);
	
	// Marcar como lido
	mysql_format(mySQL_Server, query, sizeof query, "UPDATE email SET `lido` = '1' WHERE `id` = '%d'", index);
	mysql_pquery(mySQL_Server, query);
}

stock ShowPlayerEmailEnviado(playerid, index)
{
	new Cache:serverCache;
	new query[255];
	mysql_format(mySQL_Server, query, sizeof query, "SELECT * FROM `email` WHERE `id` = '%d'", index);
	serverCache = mysql_query(mySQL_Server, query);

	new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    MEGAString[0] = EOS;

	    new string[255];

        strcat(MEGAString, "* E-mail que você enviou:\n\n");
	    cache_get_value_name(0, "de", query);
	    format(string, sizeof string, "{F5DEB3}* Remetente: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);
	    
	    cache_get_value_name(0, "para", query);
	    format(string, sizeof string, "{F5DEB3}* destinatário: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);

	    cache_get_value_name(0, "data", query);
	    format(string, sizeof string, "{F5DEB3}* Data do envio: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);

	    cache_get_value_name(0, "mensagem", query);

        if (strlen(query) > 75) {

			new posSpace = strfind(query, " ", true, 74);

            if (posSpace != -1) {

				strins(query, "\n", posSpace);
            }
        }

	    format(string, sizeof string, "{F5DEB3}* Mensagem: {FFFFFF}%s\n", query);
	    strcat(MEGAString, string);

	    ShowPlayerDialog(playerid, 370, DIALOG_STYLE_MSGBOX, "E-mail que você enviou", MEGAString, "Voltar", "");

	} else {
	    ShowPlayerDialog(playerid, 362, DIALOG_STYLE_MSGBOX, " ", "\n\t{FF5500}NADA CONSTA NESSA MENSAGEM\n", "Voltar", "");
	}

	cache_delete(serverCache);
}

stock DeletePlayerEmail(playerid, index) {

    SendClientMessage(playerid, COLOR_YELLOW2, "* Excluindo um e-mail, aguarde...");
	new query[75];
	mysql_format(mySQL_Server, query, sizeof query, "DELETE FROM `email` WHERE `id` = '%d'", index);
	mysql_tquery(mySQL_Server, query, "ListPlayerInbox", "d", playerid);
}

CMD:email(playerid) {

    if (!IsPlayerHaveItem(playerid, ITEM_TYPE_NOTEBOOK))return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não tem um Notebook, compre um no mercado 24/7 !");

	new string[75];
	format(string, sizeof(string), "* %s pega seu notebook", PlayerName[playerid]);
	SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);

    ShowPlayerEmailDialog(playerid);
	return 1;
}





