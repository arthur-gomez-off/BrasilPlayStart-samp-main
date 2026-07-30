/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              � 2013 - 2017
                             M�dulo: Agenda
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_PLAYER_NUMBERS_AGENDA   (10)

stock CountPlayerNumbersAgenda(playerid)
{
	new agenda_string[75], row_count;
	
	mysql_format(mySQL_Server, agenda_string, sizeof (agenda_string), "SELECT * FROM `agendatel` WHERE `nome` = '%s' LIMIT %d", PlayerName[playerid], MAX_PLAYER_NUMBERS_AGENDA + 1);
	mysql_query(mySQL_Server, agenda_string);
	
	cache_get_row_count(row_count);

	return row_count;
}

stock AddPlayerNumberAgenda(playerid, nickname[], number)
{
	new agenda_string[255];
	mysql_format(mySQL_Server, agenda_string, sizeof (agenda_string), "INSERT INTO `agendatel` (`nome`,`tel_nome`,`tel_number`,`tel_data`) VALUES ('%s','%s','%d',CURRENT_TIMESTAMP())", PlayerName[playerid], nickname, number);
	mysql_tquery(mySQL_Server, agenda_string, "onPlayerAddContact", "d", playerid);
	
    format(agenda_string, sizeof agenda_string, "* Voc� adicionou o n�mero do contato %s, N� do Telefone: %d", nickname, number);
    SendClientMessage(playerid, COLOR_LIGHTBLUE, agenda_string);
    
	format(agenda_string, sizeof(agenda_string), "* %s anotou um n�mero em sua agenda telef�nica", PlayerName[playerid]);
	SendClientMessageInRange(30.0, playerid, agenda_string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
}

stock ListPlayerNumbersAgenda(playerid)
{
	new agenda_string[128];

	mysql_format(mySQL_Server, agenda_string, sizeof (agenda_string), "SELECT * FROM `agendatel` WHERE `nome` = '%s' LIMIT %d", PlayerName[playerid], MAX_PLAYER_NUMBERS_AGENDA + 1);
	mysql_tquery(mySQL_Server, agenda_string, "OnMySQL_AgendaTel", "d", playerid);
}

serverCallback: OnMySQL_AgendaTel(playerid)
{
	new agenda_string[82],
		row_count;
	
	cache_get_row_count(row_count);

    if (row_count)
	{
		new agenda_field[MAX_PLAYER_NAME];
		new agenda_fielddate[25];
		new agenda_select;
		new id_agenda, agenda_telnumber;
		MEGAString[0] = EOS;

		strcat(MEGAString, "id  Contato\tN� do Telefone\tStatus\tData que foi adicionado\n");

		for(new agenda; agenda != row_count; agenda++)
		{
			cache_get_value_name(agenda, "tel_nome", agenda_field);
			cache_get_value_name(agenda, "tel_data", agenda_fielddate);
			cache_get_value_name_int(agenda, "tel_number", agenda_telnumber);
			cache_get_value_name_int(agenda, "id", id_agenda);

			format(agenda_string, sizeof (agenda_string), "%d.  %s\t%d\t%s\t%s\n",
			agenda, agenda_field, agenda_telnumber, IsPlayerOnline(agenda_field) ? ("{00AA00}online") : ("{FF0000}offline"), agenda_fielddate);
			strcat(MEGAString, agenda_string);
			InfoPlayers[playerid][agenda_select] = id_agenda;
			agenda_select++;
		}
		format(agenda_string, sizeof (agenda_string), "{F5DEB3}* Contatos na sua agenda telef�nica: {FFFFFF}%d/%d", row_count, MAX_PLAYER_NUMBERS_AGENDA);
		ShowPlayerDialog(playerid, 350, DIALOG_STYLE_TABLIST_HEADERS, agenda_string, MEGAString, "Selecionar", "Fechar");
	}
	else
	{
	    SendClientMessage(playerid, COLOR_LIGHTRED, "* Nenhum contato consta na sua agenda, use /agendatel addnumero para adicionar um contato !");
	}
}

serverCallback: onPlayerAddContact(playerid)
{
    ListPlayerNumbersAgenda(playerid);
}

serverCallback: onPlayerDeleteContact(playerid)
{
	SendClientMessage(playerid, COLOR_LIGHTRED, "* Contato removido com sucesso !");
	ListPlayerNumbersAgenda(playerid);
}

CMD:agendatel(playerid, params[]) {

	if ( isnull(params) ){
		return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} � {BBBBBB}Use: /agendatel [Nome]"),
			   SendClientMessage(playerid, COLOR_WHITE, "NOMES DISPON�VEIS: ver | addnumero");
	}
	
	if (!PlayerInfo[playerid][pPhoneBook]) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Voc� n�o tem uma agenda, compre uma no mercado !");
	
	new string[128];
	
	if (!strcmp(params, "ver", true)) {
	
		format(string, sizeof(string), "* %s pegou sua agenda telef�nica", PlayerName[playerid]);
		SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
	
	    ListPlayerNumbersAgenda(playerid);
	}
	else if (strfind(params, "addnumero", true) != -1) {
	
		if(gettime() < GetPVarInt(playerid, #VarFlood25))
		    return SendClientMessage(playerid, COLOR_GRAD1, #Voc� n�o pode usar este comando com tanta frequencia);
		SetPVarInt(playerid, #VarFlood25, gettime() + 5);
	
	    if (CountPlayerNumbersAgenda(playerid) >= MAX_PLAYER_NUMBERS_AGENDA) {
	        return SendClientMessage(playerid, COLOR_LIGHTRED, "* Voc� est� com sua agenda lotada !");
	    }
	
	    new strnull[25];
	    new strnick[MAX_PLAYER_NAME];
	    new strnumb;
	    
	    if (sscanf(params, "s[25]s[24]d", strnull, strnick, strnumb))
	        return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} � {BBBBBB}Use: /agenda Addnumero [Nome do jogador] [N� do Telefone]");
	    
	    AddPlayerNumberAgenda(playerid, strnick, strnumb);
	
	} else {
		SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} � {BBBBBB}Use: /agendatel [Nome]"),
  		SendClientMessage(playerid, COLOR_WHITE, "NOMES DISPON�VEIS: ver | addnumero");
	}

	return 1;
}
