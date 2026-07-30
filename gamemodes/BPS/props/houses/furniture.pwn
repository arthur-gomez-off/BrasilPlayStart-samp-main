//------- Sistema de Mobiliar a casa ---------

enum mob_I
{
	mobCreated,
	Float: mobX,
	Float: mobY,
	Float: mobZ,

	Float: mobRX,
	Float: mobRY,
	Float: mobRZ,

	mobObject,
	mobModel,
};
new MobInfo			 [MAX_HOUSES][MAX_MOVEIS][mob_I];
new bool:HouseMoveis [MAX_HOUSES];


stock addMovel(casaid, modelid, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz, worldid)
{
	for(new m; m != MAX_MOVEIS; m++){

	    if(!MobInfo[casaid][m][mobCreated]){

	        MobInfo[casaid][m][mobCreated] 	= 1;

	        MobInfo[casaid][m][mobModel] 	= modelid;

			MobInfo[casaid][m][mobX] 		= x;
			MobInfo[casaid][m][mobY] 		= y;
			MobInfo[casaid][m][mobZ] 		= z;

			MobInfo[casaid][m][mobRX] 		= rx;
			MobInfo[casaid][m][mobRY] 		= ry;
			MobInfo[casaid][m][mobRZ] 		= rz;

			MobInfo[casaid][m][mobObject]   = CreateDynamicObject(modelid, x, y, z, rx, ry, rz, worldid);

	        return m;
	    }
	}
	return -1;
}

stock countMoveis(casaid){

	new count = 0;

	for(new x; x != MAX_MOVEIS; x++){

		if(MobInfo[casaid][x][mobCreated]){

			count ++;
		}
	}

	return count;
}

stock IsPlayerInAgua(playerid) {

	new casaid = entrouCasaID[playerid];

	if (casaid == 900) return 0;

	for(new x; x != MAX_MOVEIS; x++){

		if(MobInfo[casaid][x][mobCreated] && MobInfo[casaid][x][mobModel]){

			switch(MobInfo[casaid][x][mobModel]) {

			    case 2132, 2136, 2336, 1808, 2452, 955, 1209: {

			        if (IsPlayerInRangeOfPoint(playerid, 2.0, MobInfo[casaid][x][mobX], MobInfo[casaid][x][mobY], MobInfo[casaid][x][mobZ])) {
			            return 1;
			        }
			    }
			}
		}
	}

	return 0;
}

stock salvarMovel(casaid, movelid){

	if (movelid < 0 || movelid >= MAX_MOVEIS) {
	    return 0;
	}

	new
		file[80],
		string[25],
		stringMovel[128]
	;

	format(file, sizeof file, Pasta_Casas, casaid);

	format(stringMovel, 128, "%d|%d|%f|%f|%f|%f|%f|%f",
	MobInfo[casaid][movelid][mobCreated],MobInfo[casaid][movelid][mobModel],
	MobInfo[casaid][movelid][mobX], MobInfo[casaid][movelid][mobY],MobInfo[casaid][movelid][mobZ],
	MobInfo[casaid][movelid][mobRX], MobInfo[casaid][movelid][mobRY], MobInfo[casaid][movelid][mobRZ]);

	format(string, sizeof string, "Movel_%d", movelid);

	DOF2_SetString(file, string, stringMovel);

	DOF2_SaveFile();

	return 0;
}


stock salvarMoveis(casaid){

	new
		file[80],
		string[25],
		stringMovel[128]
	;

	format(file, sizeof file, Pasta_Casas, casaid);

	for(new x; x != MAX_MOVEIS; x++){

		format(stringMovel, 128, "%d|%d|%f|%f|%f|%f|%f|%f",
		MobInfo[casaid][x][mobCreated],MobInfo[casaid][x][mobModel],
		MobInfo[casaid][x][mobX], MobInfo[casaid][x][mobY],MobInfo[casaid][x][mobZ],
		MobInfo[casaid][x][mobRX], MobInfo[casaid][x][mobRY], MobInfo[casaid][x][mobRZ]);

		format(string, sizeof string, "Movel_%d", x);

		DOF2_SetString(file, string, stringMovel);
	}

	DOF2_SaveFile();

	return 0;
}


stock carregarMoveis(casaid){

	new
		file[80],
		keyfile[24],
		string[128],
		strCoords[8][25]
	;

	format(file, sizeof file, Pasta_Casas, casaid);

	for(new x; x != MAX_MOVEIS; x++){

		format(keyfile, sizeof keyfile, "Movel_%d", x);

		format(string, sizeof string, DOF2_GetString(file, keyfile));

        split(string, strCoords, '|');


		MobInfo[casaid][x][mobCreated]	= strval(strCoords[0]);
		MobInfo[casaid][x][mobModel] 	= strval(strCoords[1]);
	    //Posicao
		MobInfo[casaid][x][mobX]		= floatstr(strCoords[2]);
		MobInfo[casaid][x][mobY] 		= floatstr(strCoords[3]);
		MobInfo[casaid][x][mobZ] 		= floatstr(strCoords[4]);
		//Rotacao
		MobInfo[casaid][x][mobRX] 		= floatstr(strCoords[5]);
		MobInfo[casaid][x][mobRY] 		= floatstr(strCoords[6]);
		MobInfo[casaid][x][mobRZ] 		= floatstr(strCoords[7]);
	}

	return 0;
}


stock createMoveisHouse(casaid) {

	if (HouseMoveis[casaid]) return 0;

	for(new x; x != MAX_MOVEIS; x++){

		if(MobInfo[casaid][x][mobCreated]) {

			MobInfo[casaid][x][mobObject] = CreateDynamicObject(MobInfo[casaid][x][mobModel],MobInfo[casaid][x][mobX],MobInfo[casaid][x][mobY],MobInfo[casaid][x][mobZ],MobInfo[casaid][x][mobRX],MobInfo[casaid][x][mobRY],MobInfo[casaid][x][mobRZ],casaid);
		}
	}

	HouseMoveis[casaid] = true;
	return 1;
}

stock destroyMoveisHouse(casaid) {

	if (!HouseMoveis[casaid]) return 0;

	foreach(new playerid : Player) {
	    if (entrouCasaID[playerid] == casaid) {
	        return 0;
	    }
	}

	for(new x; x != MAX_MOVEIS; x++){

		if(MobInfo[casaid][x][mobCreated]) {

			DestroyDynamicObject(MobInfo[casaid][x][mobObject]);
		}
	}

	HouseMoveis[casaid] = false;
	return 1;
}

stock isMovelRoubavel(modelid)
{
	switch(modelid)
	{
	    case 14705,14772,1429,1518,2595,14532,2654,19055,19056,19058,932,
		1663,1704,1705,1708,1735,1811,2096,1954,2121,2123,2240,2069,2176,2701,
		2103,2077,2777,2225,2811,1815,2855,1782,1783,1785,1787,1788,1790,19587,
		19573,19572,19933,19999,19893,19894,19878,19830,19831,19806,19805,19786,
		19787,19624,19616,19615,19614,19613,19612,19611,19592: return true;
	}
	return false;
}

stock getFogaoPerto(playerid)
{
	if (entrouCasaID[playerid] != 900)
	{
	    new casaid = entrouCasaID[playerid];

	    for(new x; x != MAX_MOVEIS; x++)
		{
	        if(MobInfo[casaid][x][mobCreated] && IsPlayerInRangeOfPoint(playerid, 1.8, MobInfo[casaid][x][mobX], MobInfo[casaid][x][mobY], MobInfo[casaid][x][mobZ]) && isMovelCooker(MobInfo[casaid][x][mobModel]))
	            return x;
	    }
	}
	return false;
}

stock isMovelCooker(modelid)
{
	switch(modelid)
	{
	    case 19915: return true;
	}
	return false;
}

stock getMovelPerto(playerid)
{
	if (entrouCasaID[playerid] != 900)
	{
	    new casaid = entrouCasaID[playerid];

		if (!strcmp(PlayerName[playerid], HouseInfo[casaid][casa_dono], true)) return false;

	    for(new x; x != MAX_MOVEIS; x++)
		{
	        if(MobInfo[casaid][x][mobCreated] && IsPlayerInRangeOfPoint(playerid, 1.8, MobInfo[casaid][x][mobX], MobInfo[casaid][x][mobY], MobInfo[casaid][x][mobZ]) && isMovelRoubavel(MobInfo[casaid][x][mobModel]))
	            return x;
	    }
	}
	return false;
}

static Float:traficantesPos[7][3] = {
	{2175.8381,-1716.1682,13.5265},
	{2015.7886,-1028.5599,24.7981},
	{1074.5594,-1889.5283,13.5469},
	{2312.6016,-1223.0970,24.1370},
	{360.3899,-1758.4163,5.6586},
	{1394.4150,-914.6793,35.4005},
	{1044.6611,-1231.4335,16.8792}
};

stock showDialogMovel(playerid)
{
	for(new traficantes; traficantes != sizeof (traficantesPos); traficantes++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, traficantesPos[traficantes][0], traficantesPos[traficantes][1], traficantesPos[traficantes][2])){

			if(GetPVarInt(playerid, "movelRoubou")){

				new
				    string[78]
				;

				MEGAString[0] = EOS;

				format(string, sizeof string, "Vender este móvel por R$%d\n", GetPVarInt(playerid, "movelGrana"));
				strcat(MEGAString, string);
				format(string, sizeof string, "Trocar este móvel por %d gramas de maconha\n", GetPVarInt(playerid, "movelMaconha"));
				strcat(MEGAString, string);
				format(string, sizeof string, "Trocar este móvel por %d pedras de crack\n", GetPVarInt(playerid, "movelCrack"));
				strcat(MEGAString, string);
				format(string, sizeof string, "Trocar este móvel por %d carreirinhas de cocaina\n", GetPVarInt(playerid, "movelCocaina"));
				strcat(MEGAString, string);

				ShowPlayerDialog(playerid, 3763, DIALOG_STYLE_LIST, "Escolha uma opção", MEGAString, "Negociar", "Sair");
			}
			else SendClientMessage(playerid, -1 ,"Você não tem nada para negociar com este traficante !");
		}
	}
}

stock resetarMoveis(casaid)
{
	for(new x; x != MAX_MOVEIS; x++)
	{
		if(MobInfo[casaid][x][mobCreated])
		{
			MobInfo[casaid][x][mobCreated] = 0;

			MobInfo[casaid][x][mobModel] = 0;

		    //Posicao
			MobInfo[casaid][x][mobX] = 0;
			MobInfo[casaid][x][mobY] = 0;
			MobInfo[casaid][x][mobZ] = 0;

			//Rotacao
			MobInfo[casaid][x][mobRX] = 0;
			MobInfo[casaid][x][mobRY] = 0;
			MobInfo[casaid][x][mobRZ] = 0;

			DestroyDynamicObject(MobInfo[casaid][x][mobObject]);

			Log::("moveisCasa", "resetarMoveis | casaid: %d | movelid: %d.", casaid, x);
		}
	}
	salvarMoveis(casaid);
}

public OnPlayerSelectDynamicObject(playerid, objectid, modelid, Float:x, Float:y, Float:z){

	for(new h; h != MAX_HOUSES; h++){

		if ( !strcmp(PlayerName[playerid], HouseInfo[h][casa_dono], false) || !strcmp(PlayerName[playerid], HouseInfo[h][casa_design], false)) {

			for(new m; m != MAX_MOVEIS; m++){

				if(MobInfo[h][m][mobCreated] && objectid == MobInfo[h][m][mobObject]){

		            SetPVarInt(playerid, "editandoh", 999);

		            EditDynamicObject(playerid, MobInfo[h][m][mobObject]);

		            SetPVarInt(playerid, "editMovel", m);

					return 1;

		        }
		    }
		}
	}
	return 1;
}

CMD:ajudamoveis(playerid)
{
    SendClientMessage(playerid, COLOR_GREY, "AJUDA MÓVEIS:");
    SendClientMessage(playerid, COLOR_GREY, "/comprarmovel /selecionarmoveis /resetarmoveis");

	return 1;
}

CMD:furtarmovel(playerid)
{
	new
		movelid = getMovelPerto(playerid),
		casaid = entrouCasaID[playerid]
	;

	if (movelid)
	{
		if(GetPVarInt(playerid, "movelRoubou"))
		    return SendClientMessage(playerid, -1 ,"Você ja roubou um móvel, agora venda ou troque por drogas !");

		if(!OrgsRoubo(playerid))
	  		return SendClientMessage(playerid, -1 ,"Você não pode roubar residências !");

		if (isMovelRoubavel(MobInfo[casaid][movelid][mobModel]))
		{
		    SetPVarInt(playerid, "movelGrana", random(5558)+4289);
		    SetPVarInt(playerid, "movelMaconha", random(87)+42);
		    SetPVarInt(playerid, "movelCrack", random(39)+14);
		    SetPVarInt(playerid, "movelCocaina", random(39)+14);
		    SetPVarInt(playerid, "movelRoubou", 1);

			SetPlayerFaceToPoint(playerid, MobInfo[casaid][movelid][mobX], MobInfo[casaid][movelid][mobY]);

			MobInfo[casaid][movelid][mobCreated] = 0;
			DestroyDynamicObject(MobInfo[casaid][movelid][mobObject]);
			salvarMoveis(casaid);

			if (casaid != GetPVarInt(playerid, "casaRoubo"))
			{
			    SendClientMessage(playerid, COLOR_GRAD1, "OBS1: Os vizinhos escutaram barulhos e chamaram a polícia, saia daqui o mais rápido possível.");
	            SendClientMessage(playerid, COLOR_GRAD1, "OBS2: Art. 155 - Subtrair, para si ou para outrem, coisa alheia móvel.");
	            SetPlayerCriminal(playerid, 255, "Furto em residência");
			}

			SendClientMessage(playerid, COLOR_LIGHTRED, "* Você pegou esse móvel, o alarme foi acionado e os policiais ja foram avisados !");
	        SendClientMessage(playerid, COLOR_LIGHTRED, "* Agora ache um traficante e tente vende-lo ou trocar por drogas.");

			CheckConquista(playerid, Conquista_RouboMovel);

			showBalao(playerid, "Agora ache um traficante para vender ou trocar", 5000);

			SetPVarInt(playerid, "casaRoubo", casaid);

            ApplyAnimation(playerid, "CARRY", "liftup", 7.1, 0, 1, 1, 0, 0);

		    SetPlayerSpecialAction(playerid, 25);

		    SetPlayerAttachedObject(playerid, Slot_Movel, MobInfo[casaid][movelid][mobModel],6,0.162000,0.131000,-0.226000,63.999984,164.399963,-96.100028,1.000000);
		}
	}
	return 1;
}

CMD:comprarmovel(playerid)
{
	new House = entrouCasaID[playerid];
	if (House != 900) {

		if (strcmp(PlayerName[playerid], HouseInfo[House][casa_dono], false) == 0 || !strcmp(PlayerName[playerid], HouseInfo[House][casa_design], false))
		{
		    if (IsPlayerInRangeOfPoint(playerid, 50.0, HouseInfo[House][saida_x], HouseInfo[House][saida_y], HouseInfo[House][saida_z]))
		    {
				if (!strcmp(PlayerName[playerid], HouseInfo[House][casa_design], true) && PlayerInfo[playerid][pEmprego] != 43) {
				    return SendClientMessage(playerid, -1, "Você é o designer dessa casa más não trabalha mais no ramo !");
				}
				    
	       		SendClientMessage(playerid, COLOR_YELLOW2, "  Escolha o tipo de movel que deseja comprar !");

	       		showBalao(playerid, "escolha um movel para comprar", 5000);

	       		ShowPlayerDialog(playerid, 7472, DIALOG_STYLE_LIST, "Escolha uma opção",
	   			"{999999}Móveis >>{FFFFFF} Quarto\n\
	   			{999999}Móveis >>{FFFFFF} Sala\n\
	    		{999999}Móveis >>{FFFFFF} Cozinha\n\
				{999999}Móveis >>{FFFFFF} Banheiro\n\
				{999999}Móveis >>{FFFFFF} Decoracão\n\
				{999999}Móveis >>{FFFFFF} Outros",
	   			"Escolher", "Sair");
			}
			else
			{
			    SendClientMessage(playerid, -1, "Você está longe do interior de uma casa onde você seja o dono/designer !");
			}
		}
		else
		{
			SendClientMessage(playerid, -1, "Essa casa não é sua ou você não é o design !");
		}
	}
	else
	{
		SendClientMessage(playerid, -1, "Você não está dentro de uma casa onde você seja o dono/designer !");
	}
	return 1;
}

CMD:selecionarmoveis(playerid)
{
	new House = entrouCasaID[playerid];

	if (House != 900)
	{
		if (strcmp(PlayerName[playerid], HouseInfo[House][casa_dono], false) == 0 || !strcmp(PlayerName[playerid], HouseInfo[House][casa_design], false))
		{
		    if (IsPlayerInRangeOfPoint(playerid, 50.0, HouseInfo[House][saida_x], HouseInfo[House][saida_y], HouseInfo[House][saida_z]))
		    {
				if (!strcmp(PlayerName[playerid], HouseInfo[House][casa_design], true) && PlayerInfo[playerid][pEmprego] != 43)
				    return SendClientMessage(playerid, -1, "Você é o designer dessa casa más não trabalha mais no ramo !");

				SelectObject(playerid);

				showBalao(playerid, "Selecione um dos moveis dentro dessa casa", 5000);

	       		SendClientMessage(playerid, COLOR_YELLOW2, "  Selecione um móvel existente nessa casa !");
			}
			else
			{
			    SendClientMessage(playerid, -1 ,"Você está longe do interior de uma casa onde você seja o dono/designer !");
			}
		}
		else
		{
			SendClientMessage(playerid, -1 ,"Essa casa não é sua ou você não é o design!");
		}
	}
	else
	{
		SendClientMessage(playerid, -1 ,"Você não está dentro de uma casa onde você seja o dono/designer !");
	}
	return 1;
}

CMD:resetarmoveis(playerid)
{
	new House = entrouCasaID[playerid];
	if (House != 900) {

		if(strcmp(PlayerName[playerid], HouseInfo[House][casa_dono], false) == 0 || !strcmp(PlayerName[playerid], HouseInfo[House][casa_design], true))
		{
		    if(IsPlayerInRangeOfPoint(playerid, 50.0, HouseInfo[House][saida_x], HouseInfo[House][saida_y], HouseInfo[House][saida_z]))
		    {
				if (!strcmp(PlayerName[playerid], HouseInfo[House][casa_design], true) && PlayerInfo[playerid][pEmprego] != 43) {
				    return SendClientMessage(playerid, -1, "Você é o designer dessa casa más não trabalha mais no ramo !");
				}
				resetarMoveis(House);

				CancelEdit(playerid);

				Log::("moveisCasa", "resetarMoveis | player: %s (%d) | entrouCasaID: %d.", PlayerName[playerid], playerid, House);

				showBalao(playerid, "Voce resetou os moveis dessa casa", 5000);

	       		SendClientMessage(playerid, COLOR_YELLOW2, "  Todos os seus móveis foram resetados com sucesso !");
			}
			else
			{
			    SendClientMessage(playerid, -1, "Você está longe do interior de uma casa onde você seja o dono/designer !");
			}
		}
		else
		{
			SendClientMessage(playerid, -1, "Essa casa não é sua ou você não é o design!");
		}
	}
	else
	{
		SendClientMessage(playerid, -1, "Você não está dentro de uma casa onde você seja o dono/designer !");
	}
	return 1;
}
