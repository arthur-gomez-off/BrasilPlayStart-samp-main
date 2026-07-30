/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                      		Módulo: Atendimento
						 ==========================

\**--------------------------------------------------------------------------**/


#define         		COR_REPORT      		0xFC6161FF
#define                 COR_ATENDIMENTO         0xFFCCCCFF

enum atendimentoEnum
{
	aValid,
	aCliente,
	aTempo,
	aProtocolo[128],
	aAssunto[128],
}
new AtendimentoInfo[MAX_PLAYERS][atendimentoEnum];

enum reportsEnum
{
	reportValid,
	reportID,
	reportAcusado,
	reportTempo,
	reportProtocolo[128],
	reportMotivo[128],
}
new reportInfo[MAX_PLAYERS][reportsEnum];

new a_string[256];        // STRING DO MÓDULO

stock OpenAtendimento(playerid, assunto[])
{
	AtendimentoInfo[playerid][aValid] 	= 1;
	AtendimentoInfo[playerid][aCliente] 		= INVALID_PLAYER_ID;
	AtendimentoInfo[playerid][aTempo] 	= gettime();
	format(AtendimentoInfo[playerid][aAssunto], 128, assunto);

	SendClientMessage(playerid, -1, "Você solicitou atendimento, caso demore use /cancelar atendimento");

	format(a_string, sizeof (a_string), "[ATENDIMENTO]: %s precisa de um admin (/atender %d) | assunto: %s", PlayerName[playerid], playerid, assunto);
	ChatHelperAdmin(0xFFDDFFFF, a_string);
	
	// Logs
	format(a_string, sizeof (a_string), "%s solicitou atendimento, assunto: %s", PlayerName[playerid], assunto);
	server_log("atendimento", a_string);
}

stock AtenterPlayer(adminid, playerid)
{
	if (!AtendimentoInfo[playerid][aValid]) return false;

	format(a_string, sizeof (a_string), "Atendimento: Você está atendendo o jogador %s | Assunto: %s", PlayerName[playerid], AtendimentoInfo[playerid][aAssunto]);
	SendClientMessage(adminid, COR_ATENDIMENTO, a_string);
	format(a_string, sizeof (a_string), "Atendimento: O admin %s atendeu você | Assunto: %s | Protocolo: %s", PlayerName[adminid], AtendimentoInfo[playerid][aAssunto], AtendimentoInfo[adminid][aProtocolo]);
	SendClientMessage(playerid, COR_ATENDIMENTO, a_string);
	SendClientMessage(playerid, COR_ATENDIMENTO, "OBS: Escreva no chat para falar com o admin. Para encerrar use o comando /terminar atendimento");
    SendClientMessage(adminid, COR_ATENDIMENTO, "OBS: Escreva no chat para falar com o jogador. Para encerrar use o comando /terminar atendimento");

	format(a_string, sizeof (a_string), "[Atendimento]: O %s %s está atendendo o jogador %s", PlayerInfo[playerid][pHelper] ? ("helper") : ("admin"), PlayerName[adminid], PlayerName[playerid]);
	ChatHelperAdmin(COLOR_LIGHTRED, a_string);
	// Logs
	server_log("atendimento", a_string);

    format(AtendimentoInfo[playerid][aProtocolo], 128, AtendimentoInfo[adminid][aProtocolo]);
    AtendimentoInfo[adminid][aValid]  		= 1;
    AtendimentoInfo[playerid][aValid] 		= 1;
	AtendimentoInfo[playerid][aCliente]		= adminid;
	AtendimentoInfo[adminid][aCliente]		= playerid;
	AtendimentoInfo[adminid][aTempo]  		= gettime();
	AtendimentoInfo[playerid][aTempo] 		= gettime();

	return 1;
}

stock TerminarAtendimento(adminid, playerid)
{
	AtendimentoInfo[playerid][aValid] 		= 0;
	AtendimentoInfo[adminid][aValid]  		= 0;
	AtendimentoInfo[adminid][aCliente]  	= INVALID_PLAYER_ID;
	AtendimentoInfo[playerid][aCliente]   	= INVALID_PLAYER_ID;
	
	new time = gettime() - AtendimentoInfo[playerid][aTempo];
	
	format(a_string, sizeof (a_string), "{00AA00}[!] {FFFFFF}O atendimento terminou, duração: {00FFFF}%s{FFFFFF}, tenha um bom jogo!", ConvertTime(time));
	SendClientMessage(playerid, -1, a_string);
	SendClientMessage(adminid,  -1, a_string);
	
	format(a_string, sizeof (a_string), "%s terminou atendimento com %s", PlayerName[adminid], PlayerName[playerid]);
	server_log("atendimento", a_string);
	
	if (time > 20)
	{
		mysql_format(mySQL_Server, a_string, sizeof (a_string), "UPDATE `ranks` SET `atendimento` = `atendimento` + 1 WHERE `nome` = '%s'", PlayerName[adminid]);
		mysql_tquery(mySQL_Server, a_string);
	}
}

stock listAtendimento(playerid)
{
	new players;
	
	MEGAString [0] = EOS;
	strcat(MEGAString, "Id  Nome\tTempo esperando\tTipo\tAssunto\n");
	
	foreach(new x : Player)
	{
	    if (reportInfo[x][reportValid] && reportInfo[x][reportID] == INVALID_PLAYER_ID && reportInfo[x][reportAcusado] != INVALID_PLAYER_ID)
		{
	       	format(a_string, sizeof (a_string), "{EEEEEE}%02d  %s\t%s\tReport\t{00FFFF}%s (%s [%d])\n", x, PlayerName[x], ConvertTime(gettime() - reportInfo[x][reportTempo]), reportInfo[x][reportMotivo],
		  	PlayerName[reportInfo[x][reportAcusado]], reportInfo[x][reportAcusado]), strcat(MEGAString, a_string);

			InfoPlayers[playerid][players] = x;
			players ++;
	    }
	    else if (AtendimentoInfo[x][aValid] && AtendimentoInfo[x][aCliente] == INVALID_PLAYER_ID)
		{
 			format(a_string, sizeof (a_string), "{EEEEEE}%02d  %s\t%s\tAtendimento\t{00FFFF}%s\n", x, PlayerName[x], ConvertTime(gettime()-AtendimentoInfo[x][aTempo]), AtendimentoInfo[x][aAssunto]);
			strcat(MEGAString, a_string);
			
			InfoPlayers[playerid][players] = x;
			players ++;
	    }
	}
	
	format(a_string, sizeof (a_string), "Players aguardando atendimento ({00FFFF}%d{FFFFFF})", players);
	ShowPlayerDialog(playerid, 117, DIALOG_STYLE_TABLIST_HEADERS, a_string, MEGAString, "Atender", "Fechar");
}

//  -------------------------------------- ( Reportar ) --------------------------------------

stock OpenReport(playerid, acusadoid, motivo[])
{
	reportInfo[playerid][reportValid] 			= 1;
	reportInfo[playerid][reportID] 				= INVALID_PLAYER_ID;
	reportInfo[playerid][reportAcusado] 		= acusadoid;
	reportInfo[playerid][reportTempo] 			= gettime();
	format(reportInfo[playerid][reportMotivo], 	128, motivo);
	
	SendClientMessage(playerid, -1, "Você abriu um report para os administradores, caso queira cancelar, use: /cancelar report");

	format(a_string, sizeof (a_string), "[REPORT]: %s está reportando %s (/areport %d) | motivo: %s", PlayerName[playerid], PlayerName[acusadoid], playerid, motivo);
	ChatHelperAdmin(COR_REPORT, a_string);

	// Logs
	format(a_string, sizeof (a_string), "[REPORT]: %s reportou %s (%d), motivo: %s", PlayerName[playerid], PlayerName[acusadoid], acusadoid, motivo);
	server_log("reports", a_string);
}

stock AtenterReport(adminid, playerid)
{
	if (!reportInfo[playerid][reportValid]) return false;

	format(a_string, sizeof (a_string), "Report: Você está atendendo %s | Acusado: %s (%d) | Motivo: %s", PlayerName[playerid], PlayerName[reportInfo[playerid][reportAcusado]], reportInfo[playerid][reportAcusado], reportInfo[playerid][reportMotivo]);
	SendClientMessage(adminid, COR_REPORT, a_string);

	format(a_string, sizeof (a_string), "Report: %s, %s atendeu você | Acusando: %s (%d) | Motivo: %s", GetAdminCargo(adminid), PlayerName[adminid], PlayerName[reportInfo[playerid][reportAcusado]], reportInfo[playerid][reportAcusado], reportInfo[playerid][reportMotivo]);
	SendClientMessage(playerid, COR_REPORT, a_string);

	SendClientMessage(playerid, COR_REPORT, "OBS: Escreva no chat para falar com o admin. Para encerrar use o comando /terminar report");
    SendClientMessage(adminid, COR_REPORT, "OBS: Escreva no chat para falar com o jogador. Para encerrar use o comando /terminar report");

	format(a_string, sizeof (a_string), "AdmCmd: O %s %s está atendendo o report de: %s", PlayerInfo[playerid][pHelper] ? ("helper") : ("admin"), PlayerName[adminid], PlayerName[playerid]);
	ChatHelperAdmin(COLOR_LIGHTRED, a_string);
	// Logs
	server_log("reports", a_string);

    format(reportInfo[playerid][reportProtocolo], 128, reportInfo[adminid][reportProtocolo]);
    reportInfo[adminid][reportValid]  			= 1;
    reportInfo[playerid][reportValid] 			= 1;
	reportInfo[playerid][reportID]    			= adminid;
	reportInfo[adminid][reportID]     			= playerid;
	reportInfo[adminid][reportAcusado]			= reportInfo[playerid][reportAcusado];
	reportInfo[adminid][reportTempo]  			= gettime();
	reportInfo[playerid][reportTempo] 			= gettime();

	return true;
}

stock CancelarReport(adminid, playerid)
{
	reportInfo[playerid][reportValid] 		= 0;
	reportInfo[adminid][reportValid]  		= 0;
	reportInfo[adminid][reportID]			= INVALID_PLAYER_ID;
	reportInfo[playerid][reportID]    		= INVALID_PLAYER_ID;
	reportInfo[adminid][reportAcusado] 		= INVALID_PLAYER_ID;

	new time = gettime() - reportInfo[playerid][reportTempo];

	format(a_string, sizeof (a_string), "[!] {FFFFFF}O report terminou, duração: {00FFFF}%s{FFFFFF}, tenha um bom jogo.", ConvertTime(time));
	SendClientMessage(playerid, COR_REPORT, a_string);
	SendClientMessage(adminid, COR_REPORT, a_string);

	format(a_string, sizeof (a_string), "%s finalizou o report com %s", PlayerName[adminid], PlayerName[playerid]);
	server_log("reports", a_string);

	if (time > 20)
	{
		mysql_format(mySQL_Server, a_string, sizeof (a_string), "UPDATE `ranks` SET `atendimento` = `atendimento` + 1 WHERE `nome` = '%s'", PlayerName[adminid]);
		mysql_tquery(mySQL_Server, a_string);
	}
}

// InfoPlayers

stock listReports(playerid)
{
	new players;

	MEGAString [0] = EOS;
	strcat(MEGAString, "Id  Nome\tTempo esperando\tAcusado/ID\tAssunto\n");
	foreach(new x : Player)
	{
	    if (reportInfo[x][reportValid] && reportInfo[x][reportID] == INVALID_PLAYER_ID && reportInfo[x][reportAcusado] != INVALID_PLAYER_ID)
		{
	       	format(a_string, sizeof (a_string), "{EEEEEE}%02d  %s\t%s\t{FF0000}%s (%d)\t{00FFFF}%s\n", x, PlayerName[x], ConvertTime(gettime()-reportInfo[x][reportTempo]),
  			PlayerName[reportInfo[x][reportAcusado]], reportInfo[x][reportAcusado], reportInfo[x][reportMotivo]), strcat(MEGAString, a_string);

			InfoPlayers[playerid][players] = x;
			players ++;
	    }
	}

	format(a_string, sizeof (a_string), "Players reportando jogador ({00FFFF}%d{FFFFFF})", players);
	ShowPlayerDialog(playerid, 118, DIALOG_STYLE_TABLIST_HEADERS, a_string, MEGAString, "Atender", "Fechar");
}

public OnPlayerText(playerid, text[])
{
	if (AtendimentoInfo[playerid][aValid] && AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID)
	{
	    if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper])
	        format(a_string, sizeof (a_string), "Atendimento [{FFFFFF}%s{FFCCCC}] %s: %s", PlayerInfo[playerid][pHelper] ? ("Helper") : ("Admin"), PlayerName[playerid], text);

	    else format(a_string, sizeof (a_string), "Atendimento [{FFFFFF}Jogador{FFCCCC}] %s: %s", PlayerName[playerid], text);
	    
	    Protocolo::(AtendimentoInfo[playerid][aProtocolo], "%s: %s", PlayerName[playerid], text);
		SendClientMessage(playerid, COR_ATENDIMENTO, a_string);
		SendClientMessage(AtendimentoInfo[playerid][aCliente], COR_ATENDIMENTO, a_string);
		
	    return false;
	}
	
	if (reportInfo[playerid][reportValid] && reportInfo[playerid][reportID] != INVALID_PLAYER_ID)
	{
	    if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper])
			format(a_string, sizeof (a_string), "Em report... [{FFFFFF}%s{FC6161}] %s: %s", PlayerInfo[playerid][pHelper] ? ("Helper") : ("Admin"), PlayerName[playerid], text);

	    else format(a_string, sizeof (a_string), "Em report... [{FFFFFF}Jogador{FC6161}] %s: %s", PlayerName[playerid], text);

        Protocolo::(reportInfo[playerid][reportProtocolo], "(REPORT) - %s: %s", PlayerName[playerid], text);
		SendClientMessage(playerid, COR_REPORT, a_string);
		SendClientMessage(reportInfo[playerid][reportID], COR_REPORT, a_string);

	    return false;
	}

	#if defined atOnPlayerText
	    return atOnPlayerText(playerid, text);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnPlayerText
	#undef OnPlayerText
#else
	#define _ALS_OnPlayerText
#endif
#define OnPlayerText atOnPlayerText
#if defined atOnPlayerText
    forward atOnPlayerText(playerid, text[]);
#endif

public OnPlayerConnect(playerid)
{
	AtendimentoInfo[playerid][aValid] 	= 0;
	AtendimentoInfo[playerid][aCliente] 		= INVALID_PLAYER_ID;
	AtendimentoInfo[playerid][aTempo] 	= 0;
	
	reportInfo[playerid][reportValid] 				= 0;
	reportInfo[playerid][reportID] 					= INVALID_PLAYER_ID;
	reportInfo[playerid][reportAcusado] 			= 0;
	reportInfo[playerid][reportTempo] 				= 0;
	
	#if defined atOnPlayerConnect
	    return atOnPlayerConnect(playerid);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnPlayerConnect
	#undef OnPlayerConnect
#else
	#define _ALS_OnPlayerConnect
#endif
#define OnPlayerConnect atOnPlayerConnect
#if defined atOnPlayerConnect
    forward atOnPlayerConnect(playerid);
#endif

public OnPlayerDisconnect(playerid, reason)
{
	if (AtendimentoInfo[playerid][aValid] && AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID)
	{
		if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper]) {
		    TerminarAtendimento(playerid, AtendimentoInfo[playerid][aCliente]);
		} else {
			TerminarAtendimento(AtendimentoInfo[playerid][aCliente], playerid);
		}
	}
	
	if (reportInfo[playerid][reportValid] && reportInfo[playerid][reportID] != INVALID_PLAYER_ID)
	{
		if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper]) CancelarReport(playerid, reportInfo[playerid][reportID]);
		else CancelarReport(reportInfo[playerid][reportID], playerid);
	}

	#if defined atOnPlayerDisconnect
	    return atOnPlayerDisconnect(playerid, reason);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnPlayerDisconnect
	#undef OnPlayerDisconnect
#else
	#define _ALS_OnPlayerDisconnect
#endif
#define OnPlayerDisconnect atOnPlayerDisconnect
#if defined atOnPlayerDisconnect
    forward atOnPlayerDisconnect(playerid, reason);
#endif

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == 116)
	{
	    if (response)
		{
	        GetPVarString(playerid, "varAtendimento", a_string, sizeof (a_string));
	        DeletePVar(playerid, "varAtendimento");

			if ( strlen ( a_string ) > 32) {
			    return SendClientMessage(playerid, -1, "O assunto deve conter no maximo 32 caracteres!");
			}

			if(gettime() < GetPVarInt(playerid, #VarFlood13))
			    return SendClientMessage(playerid, COLOR_GRAD1, #Você precisa esperar 15 segundos para solicitar atendimento novamente);
			SetPVarInt(playerid, #VarFlood13, gettime()+15);

	        OpenAtendimento(playerid, a_string);
	    }
	    return 1;
	}
	if (dialogid == 117)
	{
	    if (response && strlen(inputtext) > 5)
		{
	        new playerclick = InfoPlayers[playerid][listitem];
	        
			if (!IsPlayerConnected(playerclick)) return SendClientMessage(playerid, -1, "Este jogador não está mais conectado!");

			format(a_string, sizeof (a_string), "%d", playerclick);
			
			if (reportInfo[playerclick][reportValid])
				pc_cmd_areport(playerid, a_string);
			else
			    pc_cmd_atender(playerid, a_string);
	    }
	    return true;
	}
	
	if (dialogid == 118)
	{
	    if (response && strlen(inputtext) > 5)
		{
	        new playerclick = InfoPlayers[playerid][listitem];

			if (!IsPlayerConnected( playerclick )) return SendClientMessage(playerid, -1, "Este jogador não está mais conectado!");

			format(a_string, sizeof (a_string), "%d", playerclick);
			pc_cmd_areport(playerid, a_string);
	    }
	    return true;
	}
	#if defined atOnDialogResponse
	    return atOnDialogResponse(playerid, dialogid, response, listitem, inputtext);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnDialogResponse
	#undef OnDialogResponse
#else
	#define _ALS_OnDialogResponse
#endif
#define OnDialogResponse atOnDialogResponse
#if defined atOnDialogResponse
    forward atOnDialogResponse(playerid, dialogid, response, listitem, inputtext[]);
#endif

CMD:duvida(playerid, params[]) return pc_cmd_atendimento(playerid, params);
CMD:atendimento(playerid, params[])
{
	if (isnull (params)) return SendClientMessage(playerid, -1, "Modo de uso: /atendimento (assunto)");
	
	if (AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Você já está em um atendimento, use /terminar atendimento.");
	
	if (!playerLogado[playerid])return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não está logado no servidor.");

	if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper]) return SendClientMessage(playerid, -1, "Você não pode solicitar atendimento!");
	
	if (reportInfo[playerid][reportValid] || AtendimentoInfo[playerid][aValid]) return SendClientMessage(playerid, -1, "Você fez uma solicitação de report ou atendimento aguarde atenderem.");

	SetPVarString(playerid, "varAtendimento", params);

	format(MEGAString, sizeof MEGAString,
	"{FFFFFF}Você está prestes a solicitar um atendimento administrativo\n\n\
	Seu Nome: {00FFFF}%s\n\
	{FFFFFF}Assunto do atendimento: {00FFFF}%s\n\n\
	{FF5555}OBS: {AAAAAA}Solicite atendimento para assuntos sérios, para emergências use /emergencia ou /reportar,\n\
	caso contrario você será devidamente punido pela administração do servidor.",
	PlayerName[playerid], params);

	ShowPlayerDialog(playerid, 116, DIALOG_STYLE_MSGBOX, "{00FFFF}Solicitar atendimento", MEGAString, "Continuar", "Cancelar");

	return true;
}

stock static IsPlayerStaffValid(playerid)
{
	if (PlayerInfo[playerid][pAdmin] && modoAdminTrabalho[playerid]) return true;
	
	if (PlayerInfo[playerid][pHelper] && modoHelperAjuda[playerid]) return true;

	return false;
}

CMD:atender(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 1 && PlayerInfo[playerid][pHelper] < 1) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

	if (!IsPlayerStaffValid(playerid)) return SendClientMessage(playerid, -1, "Você não está em modo trabalho.");

	new id;
	if (sscanf(params, "u", id))
	{
	    listAtendimento(playerid);
		return SendClientMessage(playerid, -1, "Modo de uso: /atender (id do jogador) | Escolha um jogador da lista.");
	}

	if (!AtendimentoInfo[id][aValid]) return SendClientMessage(playerid, -1, "O jogador não solicitou nenhum atendimento.");

	if (AtendimentoInfo[id][aCliente] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "O jogador selecionado já está sendo atendido.");
	
	if (reportInfo[playerid][reportID] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Você está sendo atendido em um report.");

	if (AtendimentoInfo[playerid][aValid] && AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID)
	    return SendClientMessage(playerid, -1, "Você está em um atendimento, use: /terminar atendimento.");

	if (id == playerid) return SendClientMessage(playerid, -1, "Você não pode atender você mesmo!");
	
	getdate(year, month, day);
	gettime(hour, minute, second);
	
	new string[128];
    format(string, sizeof(string),"%s_%02d%02d%d%02d%02d%02d", PlayerName[playerid], day, month, year, hour, minute, second);
  	strmid(AtendimentoInfo[playerid][aProtocolo], string, 0, strlen(string), 255);
  	
  	Protocolo::(AtendimentoInfo[playerid][aProtocolo], "%s atendeu o jogador %s", PlayerName[playerid], PlayerName[id]);
  	
	AtenterPlayer(playerid, id);
	
	return true;
}

CMD:report(playerid, params[]) return pc_cmd_reportar(playerid, params);
CMD:reportar(playerid, params[])
{
	new idPlayer, motivo[128];

	if (sscanf(params, "us[128]", idPlayer, motivo)) return SendClientMessage(playerid, -1, "Modo de uso: /reportar (id do acusado) (motivo)");

	if (strlen (motivo) > 32) return SendClientMessage(playerid, -1, "O motivo deve conter no maximo 32 caracteres.");
	
	if (!IsPlayerConnected(idPlayer) || !playerLogado[idPlayer]) return SendClientMessage(playerid, -1, "O acusado não está conectado ou logado no servidor.");

	if (AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Você está sendo atendido.");

	if (reportInfo[playerid][reportID] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Você está sendo atendido em um report.");
	
	if (reportInfo[playerid][reportValid] || AtendimentoInfo[playerid][aValid]) return SendClientMessage(playerid, -1, "Você fez uma solicitação de report ou atendimento aguarde atenderem.");

	if (PlayerInfo[playerid][pAdmin]) return SendClientMessage(playerid, -1, "Você não pode fazer um report.");

	SetPVarString(playerid, "varAtendimento", params);
	
	getdate(year, month, day);
	gettime(hour, minute, second);
	
	new string[128];
    format(string, sizeof(string),"%s_%02d%02d%d%02d%02d%02d", PlayerName[playerid], day, month, year, hour, minute, second);
  	strmid(reportInfo[playerid][reportProtocolo], string, 0, strlen(string), 255);

  	Protocolo::(reportInfo[playerid][reportProtocolo], "%s atendeu o jogador %s", PlayerName[playerid], PlayerName[idPlayer]);

	OpenReport(playerid, idPlayer, motivo);

	return true;
}

CMD:areport(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 1) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

	if (!IsPlayerStaffValid(playerid)) return SendClientMessage(playerid, -1, "Você não está em modo trabalho.");

	new idPlayer;
	if (sscanf(params, "u", idPlayer))
	{
	    listAtendimento(playerid);
		return SendClientMessage(playerid, -1, "Modo de uso: /areport (id do jogador) | Escolha um jogador da lista.");
	}
	
	if (!IsPlayerConnected(idPlayer) || !playerLogado[idPlayer]) return SendClientMessage(playerid, -1, "O denunciante não está conectado ou logado no servidor.");

	if (!reportInfo[idPlayer][reportValid]) return SendClientMessage(playerid, -1, "O jogador não fez nenhum report.");

	if (reportInfo[idPlayer][reportID] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "O report selecionado já está sendo atendido.");

	if (reportInfo[playerid][reportValid] && reportInfo[playerid][reportID] != INVALID_PLAYER_ID)
	    return SendClientMessage(playerid, -1, "Você está atendendo um report, use: /terminar report.");

    if (AtendimentoInfo[playerid][aValid] && AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID)
	    return SendClientMessage(playerid, -1, "Você está em atendimento, use: /terminar atendimento.");

	if (idPlayer == playerid) return SendClientMessage(playerid, -1, "Você não pode atender você mesmo!");

	return AtenterReport(playerid, idPlayer);
}

CMD:terminar(playerid, params[])
{
	if (isnull (params))
	{
	    return SendClientMessage(playerid, -1, "Modo de uso: /terminar (nome | disponíveis abaixo)"),
		SendClientMessage(playerid, -1, "Nomes disponíveis: Atendimento, Report");
	}

	if (!strcmp(params, "atendimento", true))
	{
		if (AtendimentoInfo[playerid][aValid] && AtendimentoInfo[playerid][aCliente] != INVALID_PLAYER_ID)
		{
			if (PlayerInfo[playerid][pAdmin] || PlayerInfo[playerid][pHelper])
			    TerminarAtendimento(playerid, AtendimentoInfo[playerid][aCliente]);

			else TerminarAtendimento(AtendimentoInfo[playerid][aCliente], playerid);
		}
		else SendClientMessage(playerid, -1, "Você não está fazendo um atendimento.");
	}

	else if (!strcmp(params, "report", true))
	{
		if (reportInfo[playerid][reportValid] && reportInfo[playerid][reportID] != INVALID_PLAYER_ID)
		{
			if (PlayerInfo[playerid][pAdmin]) CancelarReport(playerid, reportInfo[playerid][reportID]);
			else CancelarReport(reportInfo[playerid][reportID], playerid);
		}
		else SendClientMessage(playerid, -1, "Você não está atendendo um report.");
	}

	return 1;
}

