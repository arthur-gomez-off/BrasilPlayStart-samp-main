

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Modulo: Portão
						|    ____  |  |   |        \_____    /
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Desenvolvedor do módulo)
						|_________/   |___|        \_________/                                  Descrição: Sistema de portão/muros/grades


		____________________________________________________________________________________________________________________________________________*/



#define 			MAX_PORTAO              800

enum PortaoEnum
{
	Float: portaoPos[3],
	Float: portaoRot[3],
	Text3D: portaoText,
	
	portaoModel,
	portaoObject,
	portaoSenha[128],
	portaoName[40],
	portaoFamily,
	portaoVencimento,
	portaoNick[MAX_PLAYER_NAME + 1],
};

new PortaoInfo[MAX_PORTAO][PortaoEnum];
new Iterator:IterWall<MAX_PORTAO>;

stock createPortao(modelid, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz, itemName[], nick[], senhaportao[] = "123")
{
    new id = Iter_Free(IterWall);
	new string[200];

	if (id != -1)
	{
	    Iter_Add(IterWall, id);

	    PortaoInfo[id][portaoPos][0]		= x;
	    PortaoInfo[id][portaoPos][1]		= y;
	    PortaoInfo[id][portaoPos][2]		= z;
	    
	    PortaoInfo[id][portaoRot][0]		= rx;
	    PortaoInfo[id][portaoRot][1]		= ry;
	    PortaoInfo[id][portaoRot][2]		= rz;

	    PortaoInfo[id][portaoModel]			= modelid;
	    
	    PortaoInfo[id][portaoFamily]		= -2;
	    
	    format(PortaoInfo[id][portaoNick], 	MAX_PLAYER_NAME, nick);
	  	format(PortaoInfo[id][portaoSenha], 128, senhaportao);
	  	format(PortaoInfo[id][portaoName], 	40, itemName);

        PortaoInfo[id][portaoObject]		= CreateDynamicObject(modelid, x, y, z, rx, ry, rz);

		switch (modelid)
		{
        	case 980:
			{
				format(string, sizeof string, "Portão %d\nDono: %s\nUse: /abrirportao para abrir", id, nick);
				PortaoInfo[id][portaoText]	=	CreateDynamic3DTextLabel(string, 0x5BD0CAFF, x, y, z, 15.0);
			}
		}
	  	Log::("portao", "%s criou um portão (P: %f %f %f) (modelid: %d) (name: %s) senha: %s", nick, x, y, z, modelid, itemName, senhaportao);

		mysql_format(mySQL_Server, string, sizeof(string),
		"INSERT INTO `portoes` (`ID`, `infos`, `senha`, `dono`, `portao_vencimento`) VALUE ('%d', '%f|%f|%f|%f|%f|%f|%d|%s|-1', '%s', '%s', TIMESTAMPADD(DAY, 7, CURRENT_TIMESTAMP()))",
		id, x, y, z, rx, ry, rz, modelid, itemName, senhaportao, nick), mysql_tquery(mySQL_Server, string);
	}
	return id;
}

stock CreatePlayerPortao(playerid, modelid, nameportao[] = "Portao")
{
    if (IsPlayerInPublic(playerid)) return SendClientMessage(playerid, -1, "Você não pode colocar em áreas públicas.");

    new Float:playerPos[4];
	GetPlayerPos(playerid, playerPos[0], playerPos[1], playerPos[2]);
	GetPlayerFacingAngle(playerid, playerPos[3]);
	GetXYInFrontOfPlayer(playerid, playerPos[0], playerPos[1], 2.0);

    new id = createPortao(modelid, playerPos[0], playerPos[1], playerPos[2] + 1.0, 0.0, 0.0, playerPos[3], nameportao, PlayerName[playerid]);
    
    if (id != -1)
	{
	    hideInventory(playerid);

	    EditDynamicObject(playerid, PortaoInfo[id][portaoObject]);
	}

	SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você colocou um portão neste local, use /portao ajuda para ver os comandos.");
	switch (modelid)
	{
	    case 980: SendClientMessage(playerid, COLOR_LIGHTBLUE, "* OBS: A senha padrão do portão é '123', você pode trocar a qualquer momento usando /senhaportao.");
	}
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Edite a posição do portão.");

    return true;
}

stock updatePortao(idp)
{
    SetDynamicObjectPos(PortaoInfo[idp][portaoObject], PortaoInfo[idp][portaoPos][0], PortaoInfo[idp][portaoPos][1], PortaoInfo[idp][portaoPos][2]);
	SetDynamicObjectRot(PortaoInfo[idp][portaoObject], PortaoInfo[idp][portaoRot][0], PortaoInfo[idp][portaoRot][1], PortaoInfo[idp][portaoRot][2]);

    new string[200];

	mysql_format(mySQL_Server, string, sizeof (string), "UPDATE `portoes` SET `infos` = '%f|%f|%f|%f|%f|%f|%d|%s|%d' WHERE `ID` = '%d'", PortaoInfo[idp][portaoPos][0], PortaoInfo[idp][portaoPos][1], PortaoInfo[idp][portaoPos][2],
	PortaoInfo[idp][portaoRot][0], PortaoInfo[idp][portaoRot][1], PortaoInfo[idp][portaoRot][2], PortaoInfo[idp][portaoModel], PortaoInfo[idp][portaoName], PortaoInfo[idp][portaoFamily], idp);
	mysql_tquery(mySQL_Server, string);
	
	switch (PortaoInfo[idp][portaoModel])
	{
	    case 980:
	    {
		    DestroyDynamic3DTextLabel(PortaoInfo[idp][portaoText]);

			format(string, sizeof string, "Portão %d\nDono: %s\nUse: /abrirportao para abrir", idp, PortaoInfo[idp][portaoNick]);
			PortaoInfo[idp][portaoText]	=	CreateDynamic3DTextLabel(string, 0x5BD0CAFF, PortaoInfo[idp][portaoPos][0], PortaoInfo[idp][portaoPos][1], PortaoInfo[idp][portaoPos][2], 15.0);
		}
	}
	return true;
}

stock GetClossestPortao(playerid)
{
	new portaoid = -1;
	new Float: distancia = 9999999.0;

	foreach(new x : IterWall)
	{
		new Float:dist = GetPlayerDistanceFromPoint(playerid, PortaoInfo[x][portaoPos][0], PortaoInfo[x][portaoPos][1], PortaoInfo[x][portaoPos][2]);

		if (dist < distancia && dist < 10.0)
		{
			distancia = dist;
			portaoid = x;
		}
	}
	return portaoid;
}

alias:portao("ajudaportao", "abrirportao");
CMD:portao(playerid, params[])
{
	if (isnull(params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /portao (nome | lista abaixo)");
		if (PlayerInfo[playerid][pAdmin] > 3000) SendClientMessage(playerid, -1, "Administração: ir | destruir");
	    return SendClientMessage(playerid, -1, "Nomes disponíveis: abrir | senha | editar | guardar | arrombar");
	}

	new string[200], null[25];

	if (!strcmp(params, "abrir", true))
	{
        new idPortao = GetClossestPortao(playerid);

		if (idPortao == -1) return true;

		switch (PortaoInfo[idPortao][portaoModel])
		{
		    case 980:
			{
			    if (!strcmp(PlayerName[playerid], PortaoInfo[idPortao][portaoNick]) || getPlayerFamily(playerid) == PortaoInfo[idPortao][portaoFamily])
				{
			        SendClientMessage(playerid, TEAM_BALLAS_COLOR, "Você acaba de abrir o seu portão, ele fechará em 5 segundos.");
			        portaoAbrir(idPortao);
				}
				else
				{
				    SetPVarInt(playerid, "varPortaoSenha", idPortao);
				    ShowPlayerDialog(playerid, 9784, DIALOG_STYLE_PASSWORD, "Senha do portão", "Digite a senha deste portão:", "Abrir", "Cancelar");
				}
			}
			default: return SendClientMessage(playerid, -1, "Este portão não tem a opção de abrir.");
		}
	}
	else if (!strcmp(params, "arrombar", true))
	{
		new idPortao = GetClossestPortao(playerid);

		if (idPortao == -1) return SendClientMessage(playerid, -1, "Você não está próximo á um portão.");

		if (!IsACop(playerid) && OnDuty[playerid] != 1 && GetPlayerOrg(playerid) != 8 && GetPlayerOrg(playerid) != 22) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é um policial ou não está fardado!");

	    if (GetPVarInt(playerid, "explodindop")) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você já está tentando arrombar um portão !");

		switch (PortaoInfo[idPortao][portaoModel])
		{
		    case 980:
			{
				format(string, sizeof(string), "* %s está tentando arrombar um portão", PlayerName[playerid]);
				SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Aguarde 30 segundos para arrombar o portão, saia de perto...");

				SetPVarInt(playerid, "explodindop", 1);
				SetTimerEx("ArrombarPortao", 30000, false, "ii", playerid, idPortao);
			}
			default: SendClientMessage(playerid, -1, "Não é possível arrombar esse tipo de portão.");
		}
	}
	else if (!strcmp(params, "guardar", true))
	{
	    new x = GetClossestPortao(playerid);

		if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de um portão!");

		if (!strcmp(PlayerName[playerid], PortaoInfo[x][portaoNick]))
		{
			if (isInventoryFull(playerid)) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não tem mais espaço em seu inventário !");

		  	SendClientMessage(playerid, TEAM_BALLAS_COLOR, " Você guardou seu portão no inventário !");

            givePlayerItem(playerid, ITEM_TYPE_PORTAO, PortaoInfo[x][portaoModel], 1, PortaoInfo[x][portaoName]);

			portaoDestruir(x);
		}
		else
		{
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é dono deste portão!");
		}
	}
	else if (!strcmp(params, "editar", true))
	{
		new x = GetClossestPortao(playerid);

		if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de um portão!");

		if (!strcmp(PlayerName[playerid], PortaoInfo[x][portaoNick]))
		{
			SendClientMessage(playerid, TEAM_BALLAS_COLOR, " Você está editando este portão !");

	        EditDynamicObject(playerid, PortaoInfo[x][portaoObject]);
		}
		else
		{
		    SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não é dono deste portão!");
		}
	}
	else if (!strcmp(params, "destruir", true)) return SendClientMessage(playerid, COLOR_LIGHTRED, "Temporariamente inativo");
	/*{
		if (PlayerInfo[playerid][pAdmin] < 1337) return SendClientMessage(playerid, -1, "Você não está autorizado a usar este comando !");

		new x = GetClossestPortao(playerid);

		if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de um portão!");

	 	SendClientMessage(playerid, TEAM_BALLAS_COLOR, " Você destruiu este portão !");
	 	
	 	mysql_format(mySQL_Server, string, sizeof(string), "INSERT INTO `celular_correio` (`para`,`tipo`,`modelo`,`quantidade`,`nome`) VALUES ('%e', '38', '%d', '1', '%s')",
		PortaoInfo[x][portaoNick], PortaoInfo[x][portaoModel], PortaoInfo[x][portaoName]), mysql_tquery(mySQL_Server, string, "","");

		portaoDestruir(x);

		format(string, sizeof(string), "Admin: %s destruiu o portão de %s (modelid: %d) (name: %s) (%.2f %.2f %.2f).", PlayerName[playerid], PortaoInfo[x][portaoNick], PortaoInfo[x][portaoModel], PortaoInfo[x][portaoName],
		PortaoInfo[x][portaoPos][0], PortaoInfo[x][portaoPos][1], PortaoInfo[x][portaoPos][2]);
	    AdminChatToAll(COLOR_LIGHTRED, string, 1);

	    server_log("portoes", string);
	}*/
	else if (strfind(params, "senha", true) != -1)
	{
      	new senhaportao[128];

		if (sscanf(params, "s[25]s[128]", null, senhaportao)) return SendClientMessage(playerid, -1, "Modo de uso: /portao senha (senha do portão)");

	    new x = GetClossestPortao(playerid);

		if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de um portão!");

		switch (PortaoInfo[x][portaoModel])
		{
		    case 980:
			{
			    if (strcmp(PlayerName[playerid], PortaoInfo[x][portaoNick])) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Este portão não pertence a você !");
			    
				format(string, sizeof string, "Você trocou a senha desse portão para: {FFFFFF}%s", senhaportao);
				SendClientMessage(playerid, COLOR_YELLOW2, string);

				format(PortaoInfo[x][portaoSenha], 128, senhaportao);

				mysql_format(mySQL_Server, string, sizeof (string), "UPDATE `portoes` SET `senha` = '%s' WHERE `ID` = '%d'", senhaportao, x);
				mysql_tquery(mySQL_Server, string);
			}
			default: SendClientMessage(playerid, -1, "Este portão não precisa de senha.");
		}
	}
	else if (strfind(params, "ir", true) != -1)
	{
     	if (PlayerInfo[playerid][pAdmin] < 1) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

		new portaoid;
		if (sscanf(params, "s[25]d", null, portaoid)) return SendClientMessage(playerid, -1, "Modo de uso: /portao ir (id do portão)");

		if (portaoid < 0 || portaoid >= MAX_PORTAO) return SendClientMessage(playerid, -1, "O limite de portões é 800 (0 á 800) apenas.");

		SetPlayerInterior(playerid, 0), SetPlayerVirtualWorld(playerid, 0);

		SetPlayerPos(playerid, PortaoInfo[portaoid][portaoPos][0], PortaoInfo[portaoid][portaoPos][1] + 1.0, PortaoInfo[portaoid][portaoPos][2] + 1.0);

		format(string, sizeof string, "Você foi teleportado até o portão (ID: %d).", portaoid);
	 	SendClientMessage(playerid, 0xFFDEADFF, string);
	}
	else if (strfind(params, "permissao", true) != -1)
	{
      	new familyID;
		if (sscanf(params, "s[25]d", null, familyID)) return SendClientMessage(playerid, -1, "Modo de uso: /portao permissao (id da família)");

	    new x = GetClossestPortao(playerid);
		if (x == -1) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está perto de um portão!");

		switch (PortaoInfo[x][portaoModel])
		{
		    case 980:
			{
			    if (strcmp(PlayerName[playerid], PortaoInfo[x][portaoNick])) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Este portão não pertence a você !");

				format(string, sizeof string, "Você deu permissão para a família %s, abrir o portão sem senha.", familyInfo[familyID][familyName]);
				SendClientMessage(playerid, COLOR_YELLOW2, string);
				SendClientMessage(playerid, -1, "Caso queira remover a permissão, use: /portao permissao -2");

				PortaoInfo[x][portaoFamily] = familyID;

				mysql_format(mySQL_Server, string, sizeof (string), "UPDATE `portoes` SET `infos` = '%f|%f|%f|%f|%f|%f|%d|%s|%d' WHERE `ID` = '%d'", PortaoInfo[x][portaoPos][0], PortaoInfo[x][portaoPos][1], PortaoInfo[x][portaoPos][2],
				PortaoInfo[x][portaoRot][0], PortaoInfo[x][portaoRot][1], PortaoInfo[x][portaoRot][2], PortaoInfo[x][portaoModel], PortaoInfo[x][portaoName], PortaoInfo[x][portaoFamily], x);
				mysql_tquery(mySQL_Server, string);
			}
			default: SendClientMessage(playerid, -1, "Este portão não precisa de permissão.");
		}
	}
	else
	{
	    SendClientMessage(playerid, -1, "Nomes disponíveis: abrir | senha | editar | guardar | arrombar | permissao");
	    if (PlayerInfo[playerid][pAdmin] > 3000) SendClientMessage(playerid, -1, "Administração: ir | destruir");
	}
	return true;
}

serverCallback: ArrombarPortao(playerid, id)
{
	new rdon = random(10);

	CreateExplosion(PortaoInfo[id][portaoPos][0], PortaoInfo[id][portaoPos][1], PortaoInfo[id][portaoPos][2], 0, 1.0);
	SetPVarInt(playerid, "explodindop", 0);

	if (rdon < 6)
	{
	    SendClientMessage(playerid, COLOR_LIGHTRED, "* O portão foi arrombado com sucesso, o mesmo fechará em 1 minuto !");

	    portaoAbrir(id, 60000);
	}
	else SendClientMessage(playerid, COLOR_LIGHTRED, "A força do explosivo não foi suficiente para arrombar o portão.");

}

stock portaoAbrir(p, tempo=5000)
{
	MoveDynamicObject(PortaoInfo[p][portaoObject], PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2]-10.0, 5.0, PortaoInfo[p][portaoRot][0], PortaoInfo[p][portaoRot][1], PortaoInfo[p][portaoRot][2]);

	foreach(new playerid : Player)
	{
	    if (IsPlayerInRangeOfPoint(playerid, 20.0, PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2]))
		{
	        PlayerPlaySound(playerid, 12201, PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2]);
	    }
	}
	SetTimerEx("voltarPortao", tempo, 0, "i", p);
}

serverCallback: voltarPortao(p)
{
    MoveDynamicObject(PortaoInfo[p][portaoObject], PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2], 5.0, PortaoInfo[p][portaoRot][0], PortaoInfo[p][portaoRot][1], PortaoInfo[p][portaoRot][2]);

	foreach(new playerid : Player)
	{
	    if (IsPlayerInRangeOfPoint(playerid, 20.0, PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2]))
		{
	        PlayerPlaySound(playerid, 12201, PortaoInfo[p][portaoPos][0], PortaoInfo[p][portaoPos][1], PortaoInfo[p][portaoPos][2]);
	    }
	}
	return true;
}

stock portaoDestruir(idp)
{
	new string[210];
	
	if (Iter_Contains(IterWall, idp))
	{
		Iter_Remove(IterWall, idp);
		
		DestroyDynamicObject(PortaoInfo[idp][portaoObject]);
		DestroyDynamic3DTextLabel(PortaoInfo[idp][portaoText]);

	    mysql_format(mySQL_Server, string, sizeof string, "DELETE FROM `portoes` WHERE `ID` = '%d'", idp);
		mysql_tquery(mySQL_Server, string);
 	}
}

stock carregarPortoes()
{
    new rows;

	mysql_query(mySQL_Server, "SELECT * FROM portoes ORDER BY ID ASC");
	cache_get_row_count(rows);

	if (rows > 0)
	    for(new i = 0; i < rows; i++)
			onLoadServerPortoes(i);

	printf("[PORTAO]: %d portoes foram carregados...", Iter_Count(IterWall));
}

serverCallback: onLoadServerPortoes(row)
{
    new portao_read[9][25];
	new portao_string[228];
	new string[80];
	new id;
	cache_get_value_int(row, "ID", id);

   	Iter_Add(IterWall, id);

	cache_get_value_name(row, "infos", portao_string);
	split(portao_string, portao_read, '|');

	PortaoInfo[id][portaoPos][0] 			= floatstr(portao_read[0]);
	PortaoInfo[id][portaoPos][1] 			= floatstr(portao_read[1]);
	PortaoInfo[id][portaoPos][2] 			= floatstr(portao_read[2]);
	PortaoInfo[id][portaoRot][0] 			= floatstr(portao_read[3]);
	PortaoInfo[id][portaoRot][1] 			= floatstr(portao_read[4]);
	PortaoInfo[id][portaoRot][2] 			= floatstr(portao_read[5]);
	PortaoInfo[id][portaoModel] 			= strval(portao_read[6]);
	format(PortaoInfo[id][portaoName], 		30, portao_read[7]);
	PortaoInfo[id][portaoFamily] 			= strval(portao_read[8]);

	cache_get_value_name(row, "senha", portao_string);
    format(PortaoInfo[id][portaoSenha], 60, portao_string);
    
    cache_get_value_name(row, "dono", portao_string);
    format(PortaoInfo[id][portaoNick], 40, portao_string);

	PortaoInfo[id][portaoObject] = CreateDynamicObject(PortaoInfo[id][portaoModel], PortaoInfo[id][portaoPos][0], PortaoInfo[id][portaoPos][1], PortaoInfo[id][portaoPos][2],
																					PortaoInfo[id][portaoRot][0], PortaoInfo[id][portaoRot][1], PortaoInfo[id][portaoRot][2]);

	switch (PortaoInfo[id][portaoModel])
	{
    	case 980:
		{
			format(string, sizeof string, "Portão %d\nDono: %s\nUse: {FFFFFF}/portao abrir {5BD0CA}para abrir", id, PortaoInfo[id][portaoNick]);
		    PortaoInfo[id][portaoText] = CreateDynamic3DTextLabel(string, 0x5BD0CAFF, PortaoInfo[id][portaoPos][0], PortaoInfo[id][portaoPos][1], PortaoInfo[id][portaoPos][2], 15.0);
		}
	}
}
