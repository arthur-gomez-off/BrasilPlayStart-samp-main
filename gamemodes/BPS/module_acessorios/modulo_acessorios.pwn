/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: acessorios
						 ==========================

\**--------------------------------------------------------------------------**/

enum AcessorioEnum
{
	acessorioValid,
	acessorioNome[75],
	acessorioModelo,
	acessorioBone,
	
	// Coordenadas
	Float:acessorioPos[3],
	
	// Rotação
	Float:acessorioRot[3],
	
	// Tamanho
	Float:acessorioTam[3],
	
	// Cores
	acessorioColor1,
	acessorioColor2,
}

new samp_BonesNames[19][25] =
{
	"Nenhum",
	"Espinha",
	"Cabeça",
	"Ombro esquerdo",
	"Ombro direito",
	"Mão esquerda",
	"Mão direita",
	"Coxa esquerda",
	"Coxa direita",
	"Pé esquerdo",
	"Pé direito",
	"Panturrilha esquerda",
	"Panturrilha direita",
	"Antebraço esquerdo",
	"Antebraço direito",
	"Clavícula esquerdo",
	"Clavícula direito",
	"Pescoço",
	"Mandíbula"
};

new acessorioInfo[MAX_PLAYERS][MAX_PLAYER_ATTACHED_OBJECTS][AcessorioEnum];

stock ace_SetPlayerAttachedObject(playerid, acessorio[], index, modelid, bone, Float:fOffsetX = 0.0, Float:fOffsetY = 0.0, Float:fOffsetZ = 0.0, Float:fRotX = 0.0, Float:fRotY = 0.0, Float:fRotZ = 0.0, Float:fScaleX = 1.0, Float:fScaleY = 1.0, Float:fScaleZ = 1.0, materialcolor1 = 0, materialcolor2 = 0)
{
	if (index < 0 || index >= MAX_PLAYER_ATTACHED_OBJECTS) return false;

	format(acessorioInfo[playerid][index][acessorioNome], 75, acessorio);
	acessorioInfo[playerid][index][acessorioValid] 	= 1;
	acessorioInfo[playerid][index][acessorioModelo] = modelid;
	acessorioInfo[playerid][index][acessorioBone] 	= bone;
	// Coordenadas
	acessorioInfo[playerid][index][acessorioPos][0] = fOffsetX;
	acessorioInfo[playerid][index][acessorioPos][1] = fOffsetY;
	acessorioInfo[playerid][index][acessorioPos][2] = fOffsetZ;
	// Rotação
	acessorioInfo[playerid][index][acessorioRot][0] = fRotX;
	acessorioInfo[playerid][index][acessorioRot][1] = fRotY;
	acessorioInfo[playerid][index][acessorioRot][2] = fRotZ;
	// Tamanho
	acessorioInfo[playerid][index][acessorioTam][0] = fScaleX;
	acessorioInfo[playerid][index][acessorioTam][1] = fScaleY;
	acessorioInfo[playerid][index][acessorioTam][2] = fScaleZ;
	// Cores
	acessorioInfo[playerid][index][acessorioColor1] = materialcolor1;
	acessorioInfo[playerid][index][acessorioColor2] = materialcolor2;
	// Setar objeto
	SetPlayerAttachedObject(playerid, index, modelid, bone, fOffsetX, fOffsetY, fOffsetZ, fRotX, fRotY, fRotZ, fScaleX, fScaleY, fScaleZ, materialcolor1, materialcolor2);
	
	//
	savePlayerAcessorio(playerid, index);
	return 1;
}
stock ace_RemovePlayerAttachedObject(playerid, index)
{
	if (index < 0 || index >= MAX_PLAYER_ATTACHED_OBJECTS) return false;

	format(acessorioInfo[playerid][index][acessorioNome], 75, "Nenhum");
	acessorioInfo[playerid][index][acessorioValid]  = 0;
	acessorioInfo[playerid][index][acessorioModelo] = 0;
	acessorioInfo[playerid][index][acessorioBone] 	= 0;
	// Coordenadas
	acessorioInfo[playerid][index][acessorioPos][0] = 0.0;
	acessorioInfo[playerid][index][acessorioPos][1] = 0.0;
	acessorioInfo[playerid][index][acessorioPos][2] = 0.0;
	// Rotação
	acessorioInfo[playerid][index][acessorioRot][0] = 0.0;
	acessorioInfo[playerid][index][acessorioRot][1] = 0.0;
	acessorioInfo[playerid][index][acessorioRot][2] = 0.0;
	// Tamanho
	acessorioInfo[playerid][index][acessorioTam][0] = 1.0;
	acessorioInfo[playerid][index][acessorioTam][1] = 1.0;
	acessorioInfo[playerid][index][acessorioTam][2] = 1.0;
	// Cores
	acessorioInfo[playerid][index][acessorioColor1] = 0;
	acessorioInfo[playerid][index][acessorioColor2] = 0;
	
	RemovePlayerAttachedObject(playerid, index);
	
	savePlayerAcessorio(playerid, index);
	return 1;
}

stock setPlayerAcessorios(playerid)
{
	// Setar acessorios salvos
	
	for(new index; index != MAX_PLAYER_ATTACHED_OBJECTS; index++)
	{
	    if (acessorioInfo[playerid][index][acessorioValid])
		{
	    	SetPlayerAttachedObject(playerid, index, acessorioInfo[playerid][index][acessorioModelo],acessorioInfo[playerid][index][acessorioBone], acessorioInfo[playerid][index][acessorioPos][0],
			acessorioInfo[playerid][index][acessorioPos][1], acessorioInfo[playerid][index][acessorioPos][2], acessorioInfo[playerid][index][acessorioRot][0],acessorioInfo[playerid][index][acessorioRot][1],
			acessorioInfo[playerid][index][acessorioRot][2], acessorioInfo[playerid][index][acessorioTam][0],acessorioInfo[playerid][index][acessorioTam][1],acessorioInfo[playerid][index][acessorioTam][2],
			acessorioInfo[playerid][index][acessorioColor1], acessorioInfo[playerid][index][acessorioColor2]);
	    }
	}
}

// Salvar acessorios
stock savePlayerAcessorio(playerid, index)
{
	if (index < 0 || index >= MAX_PLAYER_ATTACHED_OBJECTS) return false;

	new string_save[165];
	mysql_format(mySQL_Server, string_save, sizeof (string_save), "UPDATE `player` SET `itens_%d` = '%d|%s|%d|%d|%.4f|%.4f|%.4f|%.4f|%.4f|%.4f|%.4f|%.4f|%.4f|%d|%d' WHERE `ID` = '%d'",
	index, acessorioInfo[playerid][index][acessorioValid], acessorioInfo[playerid][index][acessorioNome], acessorioInfo[playerid][index][acessorioModelo], acessorioInfo[playerid][index][acessorioBone],
	acessorioInfo[playerid][index][acessorioPos][0],acessorioInfo[playerid][index][acessorioPos][1],acessorioInfo[playerid][index][acessorioPos][2], acessorioInfo[playerid][index][acessorioRot][0],
	acessorioInfo[playerid][index][acessorioRot][1],acessorioInfo[playerid][index][acessorioRot][2], acessorioInfo[playerid][index][acessorioTam][0],acessorioInfo[playerid][index][acessorioTam][1],
	acessorioInfo[playerid][index][acessorioTam][2], acessorioInfo[playerid][index][acessorioColor1], acessorioInfo[playerid][index][acessorioColor2], PlayerInfo[playerid][pID]);

	// Salvar mysql
	mysql_tquery(mySQL_Server, string_save);
	return 1;
}

stock showPlayerAcessoriosBone(playerid)
{
	hideInventory(playerid);

	MEGAString[0] = EOS;
	
	for(new index = 1; index < sizeof (samp_BonesNames); index++)
	{
		strcat(MEGAString, samp_BonesNames[index]);
		strcat(MEGAString, "\n");
	}
	ShowPlayerDialog(playerid, 900, DIALOG_STYLE_LIST, "Escolha o local do corpo para colocar o item", MEGAString, "Selecionar", "Cancelar");
}

public OnPlayerEditAttachedObject(playerid, response, index, modelid, boneid, Float:fOffsetX, Float:fOffsetY, Float:fOffsetZ, Float:fRotX, Float:fRotY, Float:fRotZ, Float:fScaleX, Float:fScaleY, Float:fScaleZ)
{
	if (!response) return EditAttachedObject(playerid, index);

	if (index < 0 || index >= MAX_PLAYER_ATTACHED_OBJECTS) return true;

	// Coordenadas
	acessorioInfo[playerid][index][acessorioPos][0] = fOffsetX;
	acessorioInfo[playerid][index][acessorioPos][1] = fOffsetY;
	acessorioInfo[playerid][index][acessorioPos][2] = fOffsetZ;
	// Rotação
	acessorioInfo[playerid][index][acessorioRot][0] = fRotX;
	acessorioInfo[playerid][index][acessorioRot][1] = fRotY;
	acessorioInfo[playerid][index][acessorioRot][2] = fRotZ;
	// Tamanho
	acessorioInfo[playerid][index][acessorioTam][0] = fScaleX;
	acessorioInfo[playerid][index][acessorioTam][1] = fScaleY;
	acessorioInfo[playerid][index][acessorioTam][2] = fScaleZ;

	SetPlayerAttachedObject(playerid, index, modelid, boneid, fOffsetX, fOffsetY, fOffsetZ, fRotX, fRotY, fRotZ, fScaleX, fScaleY, fScaleZ, acessorioInfo[playerid][index][acessorioColor1], acessorioInfo[playerid][index][acessorioColor2]);

    SendClientMessage(playerid, -1, "{00AA00}[!] {FFFFFF}Acessório editado com sucesso, use {00FFFF}/acessorios {FFFFFF}para remover ou editá-los novamente!");
    
	// Salvar objeto attachado
	savePlayerAcessorio(playerid, index);
	return 1;
}

CMD:acessorios(playerid)
{
	new string[128],
	indexValid;
	
	MEGAString[0] = EOS;
	strcat(MEGAString, "Slot   Nome\tLocal do Corpo\n");
	for(new index; index != MAX_PLAYER_ATTACHED_OBJECTS; index++)
	{
	    if (acessorioInfo[playerid][index][acessorioValid])
		{
	        format(string, sizeof string, "{CCCCCC}%d  {FFFFFF}%s\t{00FFFF}%s\n", indexValid, acessorioInfo[playerid][index][acessorioNome], samp_BonesNames [acessorioInfo[playerid][index][acessorioBone]]);
            strcat(MEGAString, string);
            format(string, sizeof string, "Acessórios: %s (Slot: %d | Acessório: %s | Local: %s | Cor1: %d | Cor2: %d)", PlayerName[playerid], indexValid, acessorioInfo[playerid][index][acessorioNome],
			samp_BonesNames [acessorioInfo[playerid][index][acessorioBone]], acessorioInfo[playerid][index][acessorioColor1], acessorioInfo[playerid][index][acessorioColor2]), server_log("acessorios", string);

            InfoPlayers[playerid][indexValid] = index;
            indexValid ++;
		}
	}
	ShowPlayerDialog(playerid, 121, DIALOG_STYLE_TABLIST_HEADERS, "Seus acessórios", MEGAString, "Editar", "Fechar");

	return true;
}

public OnPlayerSpawn(playerid)
{
	setPlayerAcessorios( playerid );

	#if defined acsOnPlayerSpawn
	    return acsOnPlayerSpawn(playerid);
	#else
	    return 1;
	#endif
}
#if defined _ALS_OnPlayerSpawn
	#undef OnPlayerSpawn
#else
	#define _ALS_OnPlayerSpawn
#endif
#define OnPlayerSpawn acsOnPlayerSpawn
#if defined acsOnPlayerSpawn
	forward acsOnPlayerSpawn(playerid);
#endif
