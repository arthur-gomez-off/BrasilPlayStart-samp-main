//------------------------------------------------------------------------------

#define MAX_CONQUISTAS 		(45)
#define PASTA_CONQUISTAS    "ArquivosBPS/Contas/%s.ini"
#define Callback%0(%1)      forward %0(%1);public %0(%1)

//------------------------------------------------------------------------------

enum {
	Conquista_Registrado,
	Conquista_HeadShot,
	Conquista_Emprego,
	Conquista_Carro,
	Conquista_Casa,
	Conquista_Empresa,
	Conquista_Organizacao,
	Conquista_x1,
	Conquista_Nivel,
	Conquista_Lider,
	Conquista_SubLider,
	Conquista_Helper,
	Conquista_Admin,
	Conquista_Vip,
	Conquista_Socio,
	Conquista_SocioPower,
	Conquista_Roubo,
	Conquista_Advogado,
	Conquista_Medico,
	Conquista_Territorio,
	Conquista_Incendio,
	Conquista_Sexo,
	Conquista_Beijo,
	Conquista_Cumprimento,
	Conquista_Musica,
	Conquista_Motorista,
	Conquista_Prisao,
	Conquista_12Estrelas,
	Conquista_EasterEgg,
	Conquista_Contrato,
	Conquista_Busao,
	Conquista_Danca,
	Conquista_Mijar,
	Conquista_Solto,
	Conquista_Explosao,
	Conquista_Loteria,
	Conquista_Deposito,
	Conquista_Pizza,
	Conquista_RouboMovel,
	Conquista_Decorar,
	Conquista_Castigo,
	Conquista_Casado,
	Conquista_Alimentar,
	Conquista_Ajudante,
	Conquista_Morro,
}

//------------------------------------------------------------------------------

enum ConquistaEnum {
	ConquistaNome[75],
	ConquistaGrana,
}

//------------------------------------------------------------------------------

new PlayerText:textConquista[5][MAX_PLAYERS];
new PlayerConquistas[MAX_PLAYERS][MAX_CONQUISTAS];
new Text:viewConquistas1;
new Text:viewConquistas2;
new PlayerText:viewConquistas3[MAX_PLAYERS];
new PlayerText:viewConquistas[MAX_PLAYERS][MAX_CONQUISTAS];

//------------------------------------------------------------------------------

new ConquistaInfo[MAX_CONQUISTAS][ConquistaEnum] = {
	{"Registrado no servidor", 		7000},
	{"HeadShot", 					15000},
	{"O primeiro emprego", 			7000},
	{"O primeiro carro", 			7000},
	{"A primeira casa", 			7000},
	{"A primeira empresa", 			7000},
	{"A primeira Organizacao", 		7000},
	{"O primeiro x1 ganho", 		7000},
	{"Passar de Nivel", 			7000},
	{"Ser Lider", 					7000},
	{"Ser Sub-Lider", 				7000},
	{"Ser Helper", 					7000},
	{"Ser Admin", 					7000},
	{"Ser VIP", 					7000},
	{"Ser Socio", 					7000},
	{"Ser Socio Ouro ou maior", 			7000},
	{"O primeiro Roubo", 			7000},
	{"O primeiro preso ajustado", 	7000},
	{"O primeiro paciente curado", 	7000},
	{"O primeiro territorio", 		7000},
	{"O primeiro incendio apagado", 7000},
	{"O primeiro Sexo", 			7000},
	{"O primeiro Beijo", 			7000},
	{"O primeiro cumprimento", 		7000},
	{"A primeira musica", 			7000},
	{"Carteira de Motorista", 		7000},
	{"A primeira prisao", 			7000},
	{"8 estrelas", 					7000},
	{"Misterio resolvido", 			7000},
	{"O primeiro contrato", 		7000},
	{"Pegar o busao", 				7000},
	{"A primeira danca", 			7000},
	{"Pra que banheiro? - Mijar", 	7000},
	{"Sair da prisao", 				7000},
	{"A primeira explosao", 		7000},
	{"Ganhou na loteria", 			7000},
	{"Depositou na conta", 			7000},
	{"A primeira pizza entregue", 	7000},
	{"Ladrao de casas", 			7000},
	{"Decorando a casa", 			7000},
	{"O primeiro castigo", 			7000},
	{"Ser casado", 					7000},
	{"Se alimentar", 				7000},
	{"Avaliado positivamente", 		7000},
	{"Dono do morro", 	        	7000}
};

//------------------------------------------------------------------------------

Callback CheckConquista(playerid, conquistaid) {

	if (conquistaid < 0 || !IsPlayerConnected(playerid)) {
	    return 0;
	}
	
	if (PlayerConquistas[playerid][conquistaid]) {
	    return 0;
	}
	
	PlayerConquistas[playerid][conquistaid] = 1;
	PlayerPlaySound(playerid, 40405, 0.0, 0.0, 0.0);// Ou 14407
	
	new stringConquista[128];

	format(stringConquista, sizeof(stringConquista), "$%d - %s", ConquistaInfo[conquistaid][ConquistaGrana], ConquistaInfo[conquistaid][ConquistaNome]);
	PlayerTextDrawSetString(playerid, textConquista[4][playerid], stringConquista);
	ShowConquistas(playerid);
	SaveConquistas(playerid);
	
	GivePlayerMoney(playerid, ConquistaInfo[conquistaid][ConquistaGrana]);
	
	SetTimerEx("HideConquistas", 7000, false, "d", playerid);
	
	return 1;
}

//------------------------------------------------------------------------------

Callback SaveConquistas(playerid) {

	new stringSave[256];
	new string[15];
	
 	format(string, sizeof string, "%d", PlayerConquistas[playerid][0]);
  	strcat(stringSave, string);
	
	for(new conquista = 1; conquista != MAX_CONQUISTAS; conquista++) {

	    format(string, sizeof string, "|%d", PlayerConquistas[playerid][conquista]);
	    strcat(stringSave, string);
	}
	
	DOF2_SetString(GetPlayerPastaContas(playerid), "Conquistas", stringSave);
	DOF2_SaveFile();
}

//------------------------------------------------------------------------------

Callback LoadConquistas(playerid) {

	new string[256],
		strCoords[MAX_CONQUISTAS][12];

	format(string, sizeof string, DOF2_GetString(GetPlayerPastaContas(playerid), "Conquistas"));

    split(string, strCoords, '|');

	for(new conquista; conquista != MAX_CONQUISTAS; conquista++) {
	    PlayerConquistas[playerid][conquista] = strval(strCoords[conquista]);
	}
}

//------------------------------------------------------------------------------

Callback MostrarConquistas(playerid, forplayerid) {

	SetPVarInt(forplayerid, "varVendoConquista", playerid);
	SetPVarInt(forplayerid, "VendoConquista", 1);
	
	new string[65];
	format(string, sizeof string, "Conquistas de %s", PlayerName[playerid]);
	PlayerTextDrawSetString(forplayerid, viewConquistas3[forplayerid], string);
	
	TextDrawShowForPlayer(forplayerid, viewConquistas1);
	TextDrawShowForPlayer(forplayerid, viewConquistas2);
	PlayerTextDrawShow(forplayerid, viewConquistas3[forplayerid]);

	for(new conquista; conquista != MAX_CONQUISTAS; conquista++) {

	    if (PlayerConquistas[playerid][conquista]) {

	        PlayerTextDrawColor(forplayerid, viewConquistas[forplayerid][conquista], 0xFFFFFFFF);
			PlayerTextDrawSetSelectable(forplayerid, viewConquistas[forplayerid][conquista], 1);
		} else {
	        PlayerTextDrawColor(forplayerid, viewConquistas[forplayerid][conquista], 0xFFFFFF15);
            PlayerTextDrawSetSelectable(forplayerid, viewConquistas[forplayerid][conquista], 0);
		}
	    PlayerTextDrawShow(forplayerid, viewConquistas[forplayerid][conquista]);
	}
	SelectTextDraw(forplayerid, 0x00FF00FF);
}

//------------------------------------------------------------------------------

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(clickedid == Text:INVALID_TEXT_DRAW && GetPVarInt(playerid, "VendoConquista"))
    {
        HideViewConquistas(playerid);
    }
	#if defined cq_OnPlayerClickTextDraw
	    return cq_OnPlayerClickTextDraw(playerid, clickedid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerClickTextDraw
	#undef OnPlayerClickTextDraw
#else
	#define _ALS_OnPlayerClickTextDraw
#endif
#define OnPlayerClickTextDraw cq_OnPlayerClickTextDraw
#if defined cq_OnPlayerClickTextDraw
	forward cq_OnPlayerClickTextDraw(playerid, Text:clickedid);
#endif
//------------------------------------------------------------------------------

Callback HideViewConquistas(playerid) {

	TextDrawHideForPlayer(playerid, viewConquistas1);
	TextDrawHideForPlayer(playerid, viewConquistas2);
	PlayerTextDrawHide(playerid, viewConquistas3[playerid]);

	for(new conquista; conquista != MAX_CONQUISTAS; conquista++) {
	    PlayerTextDrawHide(playerid, viewConquistas[playerid][conquista]);
	}
	SetPVarInt(playerid, "VendoConquista", 0);
	CancelSelectTextDraw(playerid);
}

//------------------------------------------------------------------------------

GetPlayerPastaContas(playerid) {

	new NickName[MAX_PLAYER_NAME];
	new returnPasta[75];
	
	GetPlayerName(playerid, NickName, MAX_PLAYER_NAME);
	format(returnPasta, sizeof returnPasta, PASTA_CONQUISTAS, NickName);
	
	return returnPasta;
}

//------------------------------------------------------------------------------

createBaseConquistas() {

	viewConquistas1 = TextDrawCreate(521.000000, 120.000000, "usebox");
	TextDrawBackgroundColor(viewConquistas1, 0);
	TextDrawFont(viewConquistas1, 1);
	TextDrawLetterSize(viewConquistas1, 0.500000, 25.500001);
	TextDrawColor(viewConquistas1, 0);
	TextDrawSetOutline(viewConquistas1, 0);
	TextDrawSetProportional(viewConquistas1, 1);
	TextDrawSetShadow(viewConquistas1, 1);
	TextDrawUseBox(viewConquistas1, 1);
	TextDrawBoxColor(viewConquistas1, 16711730);
	TextDrawTextSize(viewConquistas1, 98.000000, 0.000000);
	TextDrawSetSelectable(viewConquistas1, 0);

	viewConquistas2 = TextDrawCreate(516.000000, 143.000000, "usebox");
	TextDrawBackgroundColor(viewConquistas2, 0);
	TextDrawFont(viewConquistas2, 1);
	TextDrawLetterSize(viewConquistas2, 0.500000, 22.500005);
	TextDrawColor(viewConquistas2, 0);
	TextDrawSetOutline(viewConquistas2, 0);
	TextDrawSetProportional(viewConquistas2, 1);
	TextDrawSetShadow(viewConquistas2, 1);
	TextDrawUseBox(viewConquistas2, 1);
	TextDrawBoxColor(viewConquistas2, 336860415);
	TextDrawTextSize(viewConquistas2, 103.000000, 0.000000);
	TextDrawSetSelectable(viewConquistas2, 0);
}

//------------------------------------------------------------------------------

Callback createTextdrawsConquistas(playerid) {

	textConquista[0][playerid] = CreatePlayerTextDraw(playerid,7.000000, 132.000000, "_");
	PlayerTextDrawBackgroundColor(playerid,textConquista[0][playerid], 255);
	PlayerTextDrawFont(playerid,textConquista[0][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textConquista[0][playerid], 0.500000, 4.600000);
	PlayerTextDrawColor(playerid,textConquista[0][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textConquista[0][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textConquista[0][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textConquista[0][playerid], 1);
	PlayerTextDrawUseBox(playerid,textConquista[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textConquista[0][playerid], 16711750);
	PlayerTextDrawTextSize(playerid,textConquista[0][playerid], 229.000000, 0.000000);
	PlayerTextDrawSetSelectable(playerid,textConquista[0][playerid], 0);

	textConquista[1][playerid] = CreatePlayerTextDraw(playerid,8.000000, 133.000000, "_");
	PlayerTextDrawBackgroundColor(playerid,textConquista[1][playerid], 255);
	PlayerTextDrawFont(playerid,textConquista[1][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textConquista[1][playerid], 0.500000, 4.400000);
	PlayerTextDrawColor(playerid,textConquista[1][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textConquista[1][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textConquista[1][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textConquista[1][playerid], 1);
	PlayerTextDrawUseBox(playerid,textConquista[1][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textConquista[1][playerid], 673720575);
	PlayerTextDrawTextSize(playerid,textConquista[1][playerid], 228.000000, 0.000000);
	PlayerTextDrawSetSelectable(playerid,textConquista[1][playerid], 0);

	textConquista[2][playerid] = CreatePlayerTextDraw(playerid,7.000000, 132.000000, "ld_chat:thumbup");
	PlayerTextDrawBackgroundColor(playerid,textConquista[2][playerid], 255);
	PlayerTextDrawFont(playerid,textConquista[2][playerid], 4);
	PlayerTextDrawLetterSize(playerid,textConquista[2][playerid], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid,textConquista[2][playerid], 16711935);
	PlayerTextDrawSetOutline(playerid,textConquista[2][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textConquista[2][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textConquista[2][playerid], 1);
	PlayerTextDrawUseBox(playerid,textConquista[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textConquista[2][playerid], 255);
	PlayerTextDrawTextSize(playerid,textConquista[2][playerid], 42.000000, 40.000000);
	PlayerTextDrawSetSelectable(playerid,textConquista[2][playerid], 0);

	textConquista[3][playerid] = CreatePlayerTextDraw(playerid,53.000000, 131.000000, "Conquista desbloqueada");
	PlayerTextDrawBackgroundColor(playerid,textConquista[3][playerid], 0);
	PlayerTextDrawFont(playerid,textConquista[3][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textConquista[3][playerid], 0.389999, 1.600000);
	PlayerTextDrawColor(playerid,textConquista[3][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textConquista[3][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textConquista[3][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textConquista[3][playerid], 0);

	textConquista[4][playerid] = CreatePlayerTextDraw(playerid,54.000000, 153.000000, "$---- - ---------- - --------");
	PlayerTextDrawBackgroundColor(playerid,textConquista[4][playerid], 0);
	PlayerTextDrawFont(playerid,textConquista[4][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textConquista[4][playerid], 0.230000, 1.000000);
	PlayerTextDrawColor(playerid,textConquista[4][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textConquista[4][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textConquista[4][playerid], 1);
	PlayerTextDrawUseBox(playerid,textConquista[4][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textConquista[4][playerid], 0);
	PlayerTextDrawTextSize(playerid,textConquista[4][playerid], 624.000000, 0.000000);
	PlayerTextDrawSetSelectable(playerid,textConquista[4][playerid], 0);
	
	createViewConquistas(playerid);
}

//------------------------------------------------------------------------------

createViewConquistas(playerid) {

	viewConquistas3[playerid] = CreatePlayerTextDraw(playerid, 107.000000, 120.000000, "Conquistas de -----");
	PlayerTextDrawBackgroundColor(playerid, viewConquistas3[playerid], 0);
	PlayerTextDrawFont(playerid, viewConquistas3[playerid], 1);
	PlayerTextDrawLetterSize(playerid, viewConquistas3[playerid], 0.439999, 1.699999);
	PlayerTextDrawColor(playerid, viewConquistas3[playerid], -1);
	PlayerTextDrawSetOutline(playerid, viewConquistas3[playerid], 0);
	PlayerTextDrawSetProportional(playerid, viewConquistas3[playerid], 1);
	PlayerTextDrawSetShadow(playerid, viewConquistas3[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, viewConquistas3[playerid], 0);

	new Float: baseX = 111.000000;
	new Float: baseY = 146.000000;
	new baseT = 0;

	for(new base; base != MAX_CONQUISTAS; base++) {

		viewConquistas[playerid][base] = CreatePlayerTextDraw(playerid, baseX, baseY, "ld_drv:goboat");
		PlayerTextDrawBackgroundColor(playerid, viewConquistas[playerid][base], 255);
		PlayerTextDrawFont(playerid, viewConquistas[playerid][base], 4);
		PlayerTextDrawLetterSize(playerid, viewConquistas[playerid][base], 0.500000, 1.000000);
		PlayerTextDrawColor(playerid, viewConquistas[playerid][base], -1);
		PlayerTextDrawSetOutline(playerid, viewConquistas[playerid][base], 0);
		PlayerTextDrawSetProportional(playerid, viewConquistas[playerid][base], 1);
		PlayerTextDrawSetShadow(playerid, viewConquistas[playerid][base], 1);
		PlayerTextDrawUseBox(playerid, viewConquistas[playerid][base], 1);
		PlayerTextDrawBoxColor(playerid, viewConquistas[playerid][base], 255);
		PlayerTextDrawTextSize(playerid, viewConquistas[playerid][base], 37.000000, 34.000000);
		PlayerTextDrawSetSelectable(playerid, viewConquistas[playerid][base], 1);

		baseT ++;
		baseX += 40.00000;

		if (baseT >= 10) {
		    baseT = 0;

		    baseX = 111.000000;
		    baseY += 40.00000;
		}
	}
}

//------------------------------------------------------------------------------

Callback ResetConquistas(playerid) {
	for(new conquista; conquista != MAX_CONQUISTAS; conquista++) {
	    PlayerConquistas[playerid][conquista] = 0;
	}
}

//------------------------------------------------------------------------------

Callback ShowConquistas(playerid) {

	for (new Textdraw; Textdraw != 5; Textdraw++) {
		PlayerTextDrawShow(playerid, textConquista[Textdraw][playerid]);
	}
}

//------------------------------------------------------------------------------

forward HideConquistas(playerid);
public HideConquistas(playerid) {

	for (new Textdraw; Textdraw != 5; Textdraw++) {
		PlayerTextDrawHide(playerid, textConquista[Textdraw][playerid]);
	}
}

//------------------------------------------------------------------------------





