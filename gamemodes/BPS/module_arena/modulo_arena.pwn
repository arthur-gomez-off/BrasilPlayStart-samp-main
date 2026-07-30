/*
*   Módulo arena
*   Desenvolvedor: Theus_Crazzy
*
*
*
*/

#define			TEMPO_ARENA_RESET		7*60000     // Defina o tempo para começar uma nova rodada


new
	Text3D:playerArenaText[MAX_PLAYERS],
	Timer:timerPlayerArena[MAX_PLAYERS],
	Float:gArenaHealth[MAX_PLAYERS][2],
	gArenaWeapons[MAX_PLAYERS][13][2],
	Text:TextDrawArena
;

new Timer:timer_arena;              // Timer de atualização da arena (rodada)
new bool:ArenaOpen = true;          // Arena aberta ou fechada (/abrirarena)

new Float:gTrainingPos[26][3] =     // Posições aleatórias ao entrar na arena
{
	{-973.9935,1061.0387,1345.6748},
	{-974.0367,1077.0967,1344.9905},
	{-976.4233,1089.6028,1344.9663},
	{-996.2937,1096.7981,1342.6528},
	{-997.5055,1068.0223,1342.5001},
	{-983.3688,1053.0817,1344.0533},
	{-995.9034,1021.7935,1341.8438},
	{-1018.9267,1025.3103,1344.2072},
	{-1020.4349,1042.5686,1342.0276},
	{-1035.0374,1043.6566,1341.9498},
	{-1032.1669,1060.9025,1344.1122},
	{-1033.3435,1086.6536,1342.8842},
	{-1026.5459,1097.8673,1342.7157},
	{-1044.4702,1093.7522,1346.4680},
	{-1055.0779,1096.3853,1343.0734},
	{-1053.4642,1079.0497,1343.2615},
	{-1073.9791,1075.3789,1341.7911},
	{-1088.6626,1094.3899,1343.7296},
	{-1106.2703,1094.3014,1341.8438},
	{-1108.1428,1080.5745,1342.3147},
	{-1129.9008,1058.0557,1346.4141},
	{-1131.1731,1041.6960,1345.7345},
	{-1125.3577,1028.9901,1345.6926},
	{-1109.0674,1024.8448,1343.4854},
	{-1115.2823,1051.2954,1342.7701},
	{-1081.5693,1025.0095,1342.5183}
};

CMD:abrirarena(playerid, params[])
{
    if (PlayerInfo[playerid][pAdmin] < 1337) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

    new string[105];
    
	if (!ArenaOpen)
	{
		ArenaOpen = true;

		format(string, sizeof string, "AdmCmd: %s, %s abriu a arena de treinos, use: /gps para saber o local!", GetAdminCargo(playerid), PlayerName[playerid]);
		SendClientMessageToAll(COLOR_LIGHTRED, string);

		timer_arena = defer timerArena[TEMPO_ARENA_RESET]();
	}
	else
	{
		ArenaOpen = false;

		format(string, sizeof string, "AdmCmd: %s, %s fechou a arena de treinos!", GetAdminCargo(playerid), PlayerName[playerid]);
		SendClientMessageToAll(COLOR_LIGHTRED, string);

		stop timer_arena;

		foreach(new i : Player)
		{
		    if (PlayerInfo[i][pTraining])
		    {
				SairArena(i);
			}
		}
	}
	return true;
}

stock setPlayerArena(playerid)
{
	ResetPlayerWeapons(playerid);

	GivePlayerWeapon(playerid, 25, 999);
	GivePlayerWeapon(playerid, 34, 999);
	GivePlayerWeapon(playerid, 31, 999);
	GivePlayerWeapon(playerid, 29, 999);
	GivePlayerWeapon(playerid, 24, 999);

	SetPlayerInterior(playerid, 10);
	SetPlayerVirtualWorld(playerid, 0);
	SetPlayerHealth(playerid, 100.0);
	SetPlayerArmour(playerid, 100.0);

	new rdon = random(sizeof gTrainingPos);

	SetPlayerPos(playerid, gTrainingPos[rdon][0], gTrainingPos[rdon][1], gTrainingPos[rdon][2]);
	
	stop timerPlayerArena[playerid];
	timerPlayerArena[playerid] = repeat timer_PlayerArena[1000](playerid);

	return true;
}

timer timer_InicioRodada[10000]()
{
	foreach(new playerid : Player)
	{
		if (PlayerInfo[playerid][pTraining] && PlayerInfo[playerid][pArenaDuel] == INVALID_PLAYER_ID)
		{
		    ClearChatbox(playerid, 20);
		    TogglePlayerControllable(playerid, true);
		    SendClientMessage(playerid, 0x00FF00FF, "» INÍCIO DA RODADA!");
		    setPlayerArena(playerid);
		    PlayerInfo[playerid][pArenaKillsRod] = 0;
		    PlayerPlaySound(playerid, 31205, 0.0, 0.0, 0.0);
		}
	}
}

timer timerArena[TEMPO_ARENA_RESET]()
{
	new arenaWins = getArenaWins();

	new string[128];
	if (arenaWins != INVALID_PLAYER_ID)
	{
		format(string, sizeof string, " » O ganhador da rodada foi {FFFFFF}%s{00FF00} com {FFFFFF}%d {00FF00}mortes !", PlayerName[arenaWins], PlayerInfo[arenaWins][pArenaKillsRod]);
	}
	else
	{
		format(string, sizeof string, " » O ganhador da rodada foi {FFFFFF}Ninguém{00FF00} com {FFFFFF}Nenhuma {00FF00}mortes !");
	}
	
	foreach(new playerid : Player)
	{
		if (PlayerInfo[playerid][pTraining] && PlayerInfo[playerid][pArenaDuel] == INVALID_PLAYER_ID)
		{
			TogglePlayerControllable(playerid, false);

			SendClientMessage(playerid, 0x00FF00FF, string);
			SendClientMessage(playerid, 0x00FF00FF, "Aguardando o inicio da rodada...");
		}
	}

	defer timer_InicioRodada[10000]();

	return true;
}

timer timer_PlayerArena[1000](playerid)
{
	if (!PlayerInfo[playerid][pTraining])
	{
     	for(new x; x != 13; x++)
		{
		    GetPlayerWeaponData(playerid, x, gArenaWeapons[playerid][x][0], gArenaWeapons[playerid][x][1]);
		}
		GetPlayerHealth(playerid, gArenaHealth[playerid][0]);
		GetPlayerArmour(playerid, gArenaHealth[playerid][1]);

	    setPlayerArena(playerid);

		PlayerInfo[playerid][pArenaKills] = 0;
		PlayerInfo[playerid][pTraining] = true;
		SendClientMessage(playerid, COLORGZ_EXE, "* Você entrou na arena de treino !");

	    DestroyDynamic3DTextLabel(playerArenaText[playerid]);

		playerArenaText[playerid] = CreateDynamic3DTextLabel("{0000FF}FPS: {FFFF00}Carregando...\n{0000FF}Ping: {FFFF00}Carregando...", -1, 0.0, 0.0, -0.7, 17.0, playerid);
	    TextDrawShowForPlayer(playerid, TextDrawArena);

		new string[50];
		format(string, sizeof string, "* %s entrou na arena de treino!", PlayerName[playerid]);

		foreach(new i : Player)
		{
		    if (PlayerInfo[i][pTraining])
		        SendClientMessage(i, COLORGZ_EXE, string);
		}
		
		TogglePlayerControllable(playerid, true);
	}
	else
	{
		static string_arena[50];
	
	    format(string_arena, sizeof string_arena, "{00AAFF}Ping: %s", getPingText(playerid));
		UpdateDynamic3DTextLabelText(playerArenaText[playerid], -1, string_arena);
	}
}

static gArenaArmas(playerid)
{
	for(new x; x != 13; x++)
	{
	    GivePlayerWeapon(playerid, gArenaWeapons[playerid][x][0], gArenaWeapons[playerid][x][1]);
	}
	SetPlayerHealth(playerid, gArenaHealth[playerid][0]);
	SetPlayerArmour(playerid, gArenaHealth[playerid][1]);
}

static getArenaWins()
{
    new wins = INVALID_PLAYER_ID,
		winsKills = 0;

    foreach(new playerid : Player)
	{
        if (PlayerInfo[playerid][pTraining])
		{
            if (PlayerInfo[playerid][pArenaKillsRod] > winsKills)
			{
                winsKills = PlayerInfo[playerid][pArenaKillsRod];
                wins 	  = playerid;
            }
        }
    }
    return wins;
}

stock updateTextDraw_Arena()
{
	static string_uparena[128];

    new winArena = getArenaWins();

	if (winArena != INVALID_PLAYER_ID)
	{
		format(string_uparena, sizeof string_uparena, "~p~~h~1| ~w~~h~%s~n~~g~~h~Mortes: ~w~~h~%d", PlayerName[winArena], PlayerInfo[winArena][pArenaKills]);
		TextDrawSetString(TextDrawArena, string_uparena);
	}
	else
	{
        TextDrawSetString(TextDrawArena, "~p~~h~1| ~w~~h~Ninguem~n~~g~~h~Mortes: ~w~~h~Nenhuma");
	}
}

stock SairArena(playerid)
{
    stop timerPlayerArena[playerid];

	SetPlayerPos(playerid, 2695.5930,-1704.6952,11.8438);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);
	ResetPlayerWeapons(playerid);
	gArenaArmas(playerid);
	DestroyDynamic3DTextLabel(playerArenaText[playerid]);
	playerArenaText[playerid] = Text3D:-1;
	TextDrawHideForPlayer(playerid, TextDrawArena);

    new string[67];
    
	format(string, sizeof string, "* %s saiu da arena de treino!", PlayerName[playerid]);
	
	foreach(new i : Player)
	{
	    if (PlayerInfo[i][pTraining])
		{
	        SendClientMessage(i, COLORGZ_EXE, string);
	    }
	}
	
 	PlayerInfo[playerid][pTraining] = false;
}

CMD:duelo(playerid, params[])return pc_cmd_duel(playerid, params);
CMD:duel(playerid, params[])
{
    if (!PlayerInfo[playerid][pTraining]) return SendClientMessage(playerid, -1, "Você não está na arena de treinos!");

    new Float:life[2];
 	GetPlayerHealth(playerid, life[0]);
 	GetPlayerArmour(playerid, life[1]);

    if ((life [0] + life [1]) < 195.0)
        return SendClientMessage(playerid, -1, "Você precisa estar com a {00FFFF}vida e colete cheios {FFFFFF}para duelar!");

    new id;
    new string_duel[256];

	if (sscanf(params, "u", id))
	{
	    if (PlayerInfo[playerid][pArenaDuel] == INVALID_PLAYER_ID)
		{
		    if (GetPlayerInterior(playerid) == 1) return setPlayerArena(playerid);

            SetPlayerPos(playerid, 1367.5123,-25.3243,1000.9219);
            SetPlayerFacingAngle(playerid, 271.4699);
            SetPlayerInterior(playerid, 1);
            SetPlayerVirtualWorld(playerid, playerid + 1000);

            format(string_duel, sizeof (string_duel), "{FF6600}[ARENA-DUEL]: {00FFFF}%s {FFFFFF}chamou alguém para um duelo, digite {00FFFF}/duelo %d{FFFFFF} para aceitar!", PlayerName[playerid], playerid);
            SendArenaMessage(string_duel);
            SendClientMessage(playerid, -1, "Caso queira cancelar o duelo digite {00FFFF}/duelo {FFFFFF}novamente!");
	    }
		else
		{
            format(string_duel, sizeof (string_duel), "{FF6600}[ARENA-DUEL]: {FFFFFF}O jogador %s {FF0000}Abandonou {FFFFFF}um duelo contra %s!", PlayerName[playerid], PlayerName[PlayerInfo[playerid][pArenaDuel]]);
            SendArenaMessage(string_duel);

            setPlayerArena(playerid);

            if (PlayerInfo[PlayerInfo[playerid][pArenaDuel]][pTraining])
                setPlayerArena(PlayerInfo[playerid][pArenaDuel]);

            PlayerInfo[PlayerInfo[playerid][pArenaDuel]][pArenaDuel] = INVALID_PLAYER_ID;
            PlayerInfo[playerid][pArenaDuel] = INVALID_PLAYER_ID;
	    }
    }
	else
	{
	    if (!IsPlayerConnected(id)) return SendClientMessage(playerid, -1, "Este jogador não está na arena de treinos!");

	    if (PlayerInfo[playerid][pArenaDuel] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Você já está em um duelo!");

	    if (PlayerInfo[id][pArenaDuel] != INVALID_PLAYER_ID) return SendClientMessage(playerid, -1, "Este jogador já está em um duelo!");

	    if (GetPlayerInterior(id) != 1) return SendClientMessage(playerid, -1, "Este jogador não está esperando um duelo!");

	    if (id == playerid) return SendClientMessage(playerid, -1, "Você não pode iniciar um duelo com você mesmo!");

	    iniciarArenaDuel(id, playerid);
    }
    return true;
}

stock iniciarArenaDuel(playerid, playerid2)
{
    // Setar player desafiante
	SetPlayerPos(playerid, 1372.0150,-19.9670,1000.9219);
	SetPlayerFacingAngle(playerid, 270.1552);
 	SetPlayerInterior(playerid, 1);
 	SetCameraBehindPlayer(playerid);
 	SetPlayerArmedWeapon(playerid, 24);
 	TogglePlayerControllable(playerid, false);
 	SetPlayerHealth(playerid, 100.0);
 	SetPlayerArmour(playerid, 100.0);
 	PlayerInfo[playerid][pArenaDuel] = playerid2;

    // Setar player que acc
	SetPlayerPos(playerid2, 1405.1292,-19.4831,1000.9130);
	SetPlayerFacingAngle(playerid2, 89.8343);
 	SetPlayerInterior(playerid2, 1);
 	SetPlayerVirtualWorld(playerid2, playerid + 1000);
 	SetCameraBehindPlayer(playerid2);
 	SetPlayerArmedWeapon(playerid2, 24);
    TogglePlayerControllable(playerid2, false);
 	SetPlayerHealth(playerid2, 100.0);
 	SetPlayerArmour(playerid2, 100.0);
 	PlayerInfo[playerid2][pArenaDuel] = playerid;

 	new string_duel[226];
    format(string_duel, sizeof (string_duel), "{FF6600}[ARENA-DUEL]: {FFFFFF}O jogador {00FFFF}%s {FFFFFF}aceitou duelar contra {00FFFF}%s{FFFFFF}!", PlayerName[playerid2], PlayerName[playerid]);
    SendArenaMessage(string_duel);

 	// Outras funções
	SetTimerEx("updateArenaDuel", 1000, false, "ddd", playerid, playerid2, 5);
}

serverCallback: updateArenaDuel(playerid, playerid2, countduel)
{
    if (!PlayerInfo[playerid][pTraining] || !PlayerInfo[playerid2][pTraining] || !IsPlayerConnected(playerid) || !IsPlayerConnected(playerid2)
	|| PlayerInfo[playerid][pArenaDuel] != playerid2 || PlayerInfo[playerid2][pArenaDuel] != playerid)
	{
		setPlayerArena(playerid);
		setPlayerArena(playerid2);
		
		return false;
    }

    if (countduel < 1)
	{
 		SetPlayerHealth(playerid, 100.0);
 		SetPlayerArmour(playerid, 100.0);
 		SetCameraBehindPlayer(playerid);
 		SetPlayerArmedWeapon(playerid, 24);
 		TogglePlayerControllable(playerid, true);
 		SetPVarInt(playerid, "duelo", gettime());

 		SetPlayerHealth(playerid2, 100.0);
 		SetPlayerArmour(playerid2, 100.0);
 		SetCameraBehindPlayer(playerid2);
 		SetPlayerArmedWeapon(playerid2, 24);
 		TogglePlayerControllable(playerid2, true);
 		SetPVarInt(playerid2, "duelo", gettime());

		PlayerPlaySound(playerid, 1057, 0.0, 0.0, 0.0);
		PlayerPlaySound(playerid2,1057, 0.0, 0.0, 0.0);

		GameTextForPlayer(playerid, "_~n~_~n~_~n~_~n~Go!", 2000, 6);
    }
	else
	{
		PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
		PlayerPlaySound(playerid2,1056, 0.0, 0.0, 0.0);

        SetCameraBehindPlayer(playerid);
        SetCameraBehindPlayer(playerid2);

	    new textcount[25];
	    format(textcount, sizeof textcount, "_~n~_~n~_~n~_~n~%d", countduel);

	    GameTextForPlayer(playerid, textcount, 2000, 6);
	    GameTextForPlayer(playerid2, textcount, 2000, 6);

        countduel --;

        SetTimerEx("updateArenaDuel", 1000, false, "ddd", playerid, playerid2, countduel);
    }

    return 1;
}

//Sistema de sounds combo

new Sounds_Anulado[1] =
{
	3 //= anulado.mp3
};
new Sounds_DoubleKill[3] =
{
	5, //= doublekill.mp3
	6, //= doublekill2.mp3
	7 //= doublekill3.mp3
};
new Sounds_Morreu[6] =
{
	8, //= eliminado.mp3
	11, //= executado.mp3
	12, //= executado2.mp3
	13, //= executado3.mp3
	32, //= voceeliminado.mp3
	33 //= voceeliminado2.mp3
};
new Sounds_Enfurecido[4] =
{
	9, //= enfurecido.mp3
	10, //= enfurecido2.mp3
	36, //= voceestaenfurecido.mp3
	37 //= voceestaenfurecido2.mp3
};
new Sounds_FirstBlod[5] =
{
	14, //= firstblod.mp3
	34, //= voceeliminouinimigo.mp3
	35, //= voceeliminouinimigo2.mp3
	16, //= inimigoeliminado.mp3
	17 //= inimigoeliminado2.mp3
};
new Sounds_Lendario[2] =
{
	20, //= lendario.mp3
	21 //= lendario2.mp3
};
new Sounds_MorteLendaria[2] =
{
	22, //= mortelendaria.mp3
	23 //= mortelendaria2.mp3
};
new Sounds_Neutralizado[2] =
{
	24, //= neutralizado.mp3
	25 //= neutralizado2.mp3
};
new Sounds_PentaKill[2] =
{
	26, //= pentakill.mp3
	27 //= pentakill2.mp3
};
new Sounds_QuadraKill[2] =
{
	28, //= quadrakill.mp3
	29 //= quadrakill2.mp3
};
new Sounds_TripleKill[2] =
{
	30, //= triplekill.mp3
	31 //= triplekill2.mp3
};
new Sounds_VoceEstaImplacavel[3] =
{
	38, //= voceestaimplacavel.mp3
	39, //= voceestaimplacavel2.mp3
 	15 //= implacavel.mp3
};
new Sounds_VoceEstaInvencivel[4] =
{
	40, //= voceestainvencivel.mp3
	41, //= voceestainvencivel2.mp3
	18, //= invencivel.mp3
	19 //= invencivel2.mp3
};
new Sounds_VoceSeTornouLendario[2] =
{
	42, //= vocesetornoulendario.mp3
	43 //= vocesetornoulendario2.mp3
};

enum comboInfo
{
	combo_Timer,
	combo_Mortes,
}
new ComboInfo[MAX_PLAYERS][comboInfo];

stock ResetCombo(playerid)
{
	ComboInfo[playerid][combo_Timer] = 0;
	ComboInfo[playerid][combo_Mortes] = 0;
}

stock CheckCombo(playerid, killerid)
{
	if (playerid == INVALID_PLAYER_ID || killerid == INVALID_PLAYER_ID) return false;

	if (gettime() > ComboInfo[killerid][combo_Timer])
	{
	    ComboInfo[killerid][combo_Mortes] = 0;
	}

	ComboInfo[killerid][combo_Timer] = gettime() + 20;
	ComboInfo[killerid][combo_Mortes] ++;

	new randomSound;
	new string_combo[145];

	switch(ComboInfo[playerid][combo_Mortes])
	{
	    case 0..3:
		{
	        randomSound = random(sizeof Sounds_Morreu);
	        Audio_Play(playerid, Sounds_Morreu[randomSound]);
	    }
	    case 4..6:
		{
	        randomSound = random(sizeof Sounds_Anulado);
	        Audio_Play(playerid, Sounds_Anulado[randomSound]);
		}
	    case 7..8:
		{
	        randomSound = random(sizeof Sounds_Neutralizado);
	        Audio_Play(playerid, Sounds_Neutralizado[randomSound]);
	    }
	    case 9..9999:
		{
	        randomSound = random(sizeof Sounds_MorteLendaria);
	        Audio_Play(playerid, Sounds_MorteLendaria[randomSound]);
	    }
	}

    if (ComboInfo[playerid][combo_Mortes] > 4)
	{
	    format(string_combo, sizeof (string_combo), "{00AA00}[ARENA-KILLS]: {00FFFF}%s {FFFFFF}interrompeu um combo de {FF0000}%d mortes{FFFFFF} de {00FFFF}%s", PlayerName[killerid], ComboInfo[playerid][combo_Mortes], PlayerName[playerid]);
		SendArenaMessage(string_combo);
    }

	switch(ComboInfo[killerid][combo_Mortes])
	{
	    case 1: Audio_Play(killerid, Sounds_FirstBlod[0]);
	    case 2:
		{
	        randomSound = random(sizeof Sounds_DoubleKill);
	        Audio_Play(killerid, Sounds_DoubleKill[randomSound]);
	    }
	    case 3:
		{
	        randomSound = random(sizeof Sounds_TripleKill);
	        Audio_Play(killerid, Sounds_TripleKill[randomSound]);
	    }
	    case 4:
		{
	        randomSound = random(sizeof Sounds_QuadraKill);
	        Audio_Play(killerid, Sounds_QuadraKill[randomSound]);
	    }
	    case 5:
		{
	        randomSound = random(sizeof Sounds_PentaKill);
	        Audio_Play(killerid, Sounds_PentaKill[randomSound]);
	    }
	    case 6:
		{
	        randomSound = random(sizeof Sounds_Enfurecido);
	        Audio_Play(killerid, Sounds_Enfurecido[randomSound]);
	    }
	    case 7:
		{
	        randomSound = random(sizeof Sounds_VoceEstaImplacavel);
	        Audio_Play(killerid, Sounds_VoceEstaImplacavel[randomSound]);
	    }
	    case 8:
		{
	        randomSound = random(sizeof Sounds_VoceEstaInvencivel);
	        Audio_Play(killerid, Sounds_VoceEstaInvencivel[randomSound]);
	    }
	    case 9:
		{
	        randomSound = random(sizeof Sounds_VoceSeTornouLendario);
	        Audio_Play(killerid, Sounds_VoceSeTornouLendario[randomSound]);
	    }
	    case 10..9999:
		{
	        randomSound = random(sizeof Sounds_Lendario);
	        Audio_Play(killerid, Sounds_Lendario[randomSound]);
	    }
	}

    if (ComboInfo[killerid][combo_Mortes] == 5)
	{
	    format(string_combo, sizeof (string_combo), "{00AA00}[ARENA-KILLS]: {00FFFF}%s {FFFFFF}está implacável com uma sequencia de {FF0000}%d mortes", PlayerName[killerid], ComboInfo[killerid][combo_Mortes]);
		SendArenaMessage(string_combo);
    }

    else if (ComboInfo[killerid][combo_Mortes] == 10)
	{
	    format(string_combo, sizeof (string_combo), "{00AA00}[ARENA-KILLS]: {00FFFF}%s {FFFFFF}se tornou lendário com uma sequencia de {FF0000}%d mortes", PlayerName[killerid], ComboInfo[killerid][combo_Mortes]);
		SendArenaMessage(string_combo);
    }
	return 1;
}
