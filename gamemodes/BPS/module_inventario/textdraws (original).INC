new PlayerText:textInventory[8]		[MAX_PLAYERS];
new PlayerText:textItemPreview		[15][MAX_PLAYERS];
new PlayerText:textQuantia			[15][MAX_PLAYERS];
new PlayerText:textOpcoes[9]		[MAX_PLAYERS];
new Float:posTextPreview			[2][15];

PlayerText:createPlayerTextPreview(playerid, slotid, Float:x, Float:y, nametext[])
{
	new PlayerText:playerTextPreview;

    playerTextPreview = CreatePlayerTextDraw(playerid, x, y, nametext);
    posTextPreview[0][slotid] = x;
    posTextPreview[1][slotid] = y;

	return playerTextPreview;
}

stock destroyOpcoes(playerid) {

	for (new xp; xp != 9; xp++) {
	    PlayerTextDrawDestroy(playerid, textOpcoes[xp][playerid]);
	    textOpcoes[xp][playerid] = PlayerText:-1;
	}
}

serverCallback: createPlayerInventory(playerid)
{
	textInventory[0][playerid] = CreatePlayerTextDraw(playerid,15.000000, 114.000000, "_");
	PlayerTextDrawBackgroundColor(playerid,textInventory[0][playerid], 255);
	PlayerTextDrawFont(playerid,textInventory[0][playerid], 0);
	PlayerTextDrawLetterSize(playerid,textInventory[0][playerid], 0.500000, 30.199998);
	PlayerTextDrawColor(playerid,textInventory[0][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textInventory[0][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textInventory[0][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textInventory[0][playerid], 1);
	PlayerTextDrawUseBox(playerid,textInventory[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textInventory[0][playerid], 437918352);
	PlayerTextDrawTextSize(playerid,textInventory[0][playerid], 421.000000, -10.000000);
	PlayerTextDrawSetSelectable(playerid,textInventory[0][playerid], 0);

	textInventory[1][playerid] = CreatePlayerTextDraw(playerid,29.000000, 107.000000, "Inventario de ~w~Theus_Crazzy");
	PlayerTextDrawBackgroundColor(playerid,textInventory[1][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[1][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[1][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[1][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textInventory[1][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[1][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[1][playerid], 0);

	textInventory[2][playerid] = CreatePlayerTextDraw(playerid,153.000000, 376.000000, "~<~---");
	PlayerTextDrawBackgroundColor(playerid,textInventory[2][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[2][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[2][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[2][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textInventory[2][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[2][playerid], 1);
	PlayerTextDrawUseBox(playerid,textInventory[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textInventory[2][playerid], 437918361);
	PlayerTextDrawTextSize(playerid,textInventory[2][playerid], 172.000000, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textInventory[2][playerid], 1);

	textInventory[3][playerid] = CreatePlayerTextDraw(playerid,270.000000, 376.000000, "---~>~");
	PlayerTextDrawBackgroundColor(playerid,textInventory[3][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[3][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[3][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[3][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textInventory[3][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[3][playerid], 1);
	PlayerTextDrawUseBox(playerid,textInventory[3][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textInventory[3][playerid], 437918361);
	PlayerTextDrawTextSize(playerid,textInventory[3][playerid], 286.000000, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textInventory[3][playerid], 1);

	textInventory[4][playerid] = CreatePlayerTextDraw(playerid,194.000000, 376.000000, "Pagina ~w~0 - 0");
	PlayerTextDrawBackgroundColor(playerid,textInventory[4][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[4][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[4][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[4][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textInventory[4][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[4][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[4][playerid], 0);

	textInventory[5][playerid] = CreatePlayerTextDraw(playerid,380.000000, 107.000000, "Fechar");
	PlayerTextDrawBackgroundColor(playerid,textInventory[5][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[5][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[5][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[5][playerid], -955708929);
	PlayerTextDrawSetOutline(playerid,textInventory[5][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[5][playerid], 1);
	PlayerTextDrawUseBox(playerid,textInventory[5][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textInventory[5][playerid], 0);
	PlayerTextDrawTextSize(playerid,textInventory[5][playerid], 413.000000, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textInventory[5][playerid], 1);

	textInventory[6][playerid] = CreatePlayerTextDraw(playerid,29.000000, 375.000000, "organizar");
	PlayerTextDrawBackgroundColor(playerid,textInventory[6][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[6][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[6][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[6][playerid], 511552767);
	PlayerTextDrawSetOutline(playerid,textInventory[6][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[6][playerid], 1);
	PlayerTextDrawUseBox(playerid,textInventory[6][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textInventory[6][playerid], 0);
	PlayerTextDrawTextSize(playerid,textInventory[6][playerid], 77.000000, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textInventory[6][playerid], 1);

	textInventory[7][playerid] = CreatePlayerTextDraw(playerid,233.000000, 107.000000, "ITENS: ~w~75/75");
	PlayerTextDrawBackgroundColor(playerid,textInventory[7][playerid], 437918272);
	PlayerTextDrawFont(playerid,textInventory[7][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textInventory[7][playerid], 0.200000, 1.100000);
	PlayerTextDrawColor(playerid,textInventory[7][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textInventory[7][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textInventory[7][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[7][playerid], 0);

	// Itens Preview
	textItemPreview[0][playerid] = createPlayerTextPreview(playerid,0,16.000000, 122.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[0][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[0][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[0][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[0][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[0][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[0][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[0][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[0][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[0][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[0][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[0][playerid], 1);

	textItemPreview[1][playerid] = createPlayerTextPreview(playerid,1,97.000000, 122.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[1][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[1][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[1][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[1][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[1][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[1][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[1][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[1][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[1][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[1][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[1][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[1][playerid], 1);

	textItemPreview[2][playerid] = createPlayerTextPreview(playerid,2,178.000000, 122.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[2][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[2][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[2][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[2][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[2][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[2][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[2][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[2][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[2][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[2][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[2][playerid], 1);

	textItemPreview[3][playerid] = createPlayerTextPreview(playerid,3,259.000000, 122.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[3][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[3][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[3][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[3][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[3][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[3][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[3][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[3][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[3][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[3][playerid], 1654);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[3][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[3][playerid], 1);

	textItemPreview[4][playerid] = createPlayerTextPreview(playerid,4,340.000000, 122.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[4][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[4][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[4][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[4][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[4][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[4][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[4][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[4][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[4][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[4][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[4][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[4][playerid], 1);

	textItemPreview[5][playerid] = createPlayerTextPreview(playerid,5,16.000000, 204.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[5][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[5][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[5][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[5][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[5][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[5][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[5][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[5][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[5][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[5][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[5][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[5][playerid], 1);

	textItemPreview[6][playerid] = createPlayerTextPreview(playerid,6,97.000000, 204.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[6][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[6][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[6][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[6][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[6][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[6][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[6][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[6][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[6][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[6][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[6][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[6][playerid], 1);

	textItemPreview[7][playerid] = createPlayerTextPreview(playerid,7,178.000000, 204.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[7][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[7][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[7][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[7][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[7][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[7][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[7][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[7][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[7][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[7][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[7][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[7][playerid], 1);

	textItemPreview[8][playerid] = createPlayerTextPreview(playerid,8,259.000000, 204.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[8][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[8][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[8][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[8][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[8][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[8][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[8][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[8][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[8][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[8][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[8][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[8][playerid], 1);

	textItemPreview[9][playerid] = createPlayerTextPreview(playerid,9,340.000000, 204.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[9][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[9][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[9][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[9][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[9][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[9][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[9][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[9][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[9][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[9][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[9][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[9][playerid], 1);

	textItemPreview[10][playerid] = createPlayerTextPreview(playerid,10,16.000000, 286.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[10][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[10][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[10][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[10][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[10][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[10][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[10][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[10][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[10][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[10][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[10][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[10][playerid], 1);

	textItemPreview[11][playerid] = createPlayerTextPreview(playerid,11,97.000000, 286.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[11][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[11][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[11][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[11][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[11][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[11][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[11][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[11][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[11][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[11][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[11][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[11][playerid], 1);

	textItemPreview[12][playerid] = createPlayerTextPreview(playerid,12,178.000000, 286.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[12][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[12][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[12][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[12][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[12][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[12][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[12][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[12][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[12][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[12][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[12][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[12][playerid], 1);

	textItemPreview[13][playerid] = createPlayerTextPreview(playerid,13,259.000000, 286.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[13][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[13][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[13][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[13][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[13][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[13][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[13][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[13][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[13][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[13][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[13][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[13][playerid], 1);

	textItemPreview[14][playerid] = createPlayerTextPreview(playerid,14,340.000000, 286.000000, "modelpreview");
	PlayerTextDrawBackgroundColor(playerid,textItemPreview[14][playerid], 437918272);
	PlayerTextDrawFont(playerid,textItemPreview[14][playerid], 5);
	PlayerTextDrawLetterSize(playerid,textItemPreview[14][playerid], 0.300000, -9.899999);
	PlayerTextDrawColor(playerid,textItemPreview[14][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textItemPreview[14][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textItemPreview[14][playerid], 1);
	PlayerTextDrawUseBox(playerid,textItemPreview[14][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textItemPreview[14][playerid], 0);
	PlayerTextDrawTextSize(playerid,textItemPreview[14][playerid], 80.000000, 81.000000);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[14][playerid], 999);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[14][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[14][playerid], 1);

	// Itens Quantidades
	textQuantia[0][playerid] = CreatePlayerTextDraw(playerid,93.000000, 192.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[0][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[0][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[0][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[0][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[0][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[0][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[0][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[0][playerid], 0);

	textQuantia[1][playerid] = CreatePlayerTextDraw(playerid,174.000000, 192.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[1][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[1][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[1][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[1][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[1][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[1][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[1][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[1][playerid], 0);

	textQuantia[2][playerid] = CreatePlayerTextDraw(playerid,255.000000, 192.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[2][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[2][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[2][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[2][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[2][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[2][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[2][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[2][playerid], 0);

	textQuantia[3][playerid] = CreatePlayerTextDraw(playerid,335.000000, 192.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[3][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[3][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[3][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[3][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[3][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[3][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[3][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[3][playerid], 0);

	textQuantia[4][playerid] = CreatePlayerTextDraw(playerid,416.000000, 192.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[4][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[4][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[4][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[4][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[4][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[4][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[4][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[4][playerid], 0);

	textQuantia[5][playerid] = CreatePlayerTextDraw(playerid,93.000000, 274.000000, "N/A"); //Contrato Hospitalar   ~r~1
	PlayerTextDrawAlignment(playerid,textQuantia[5][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[5][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[5][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[5][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[5][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[5][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[5][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[5][playerid], 0);

	textQuantia[6][playerid] = CreatePlayerTextDraw(playerid,174.000000, 274.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[6][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[6][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[6][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[6][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[6][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[6][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[6][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[6][playerid], 0);

	textQuantia[7][playerid] = CreatePlayerTextDraw(playerid,254.000000, 274.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[7][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[7][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[7][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[7][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[7][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[7][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[7][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[7][playerid], 0);

	textQuantia[8][playerid] = CreatePlayerTextDraw(playerid,334.000000, 274.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[8][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[8][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[8][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[8][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[8][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[8][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[8][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[8][playerid], 0);

	textQuantia[9][playerid] = CreatePlayerTextDraw(playerid,414.000000, 274.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[9][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[9][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[9][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[9][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[9][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[9][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[9][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[9][playerid], 0);

	textQuantia[10][playerid] = CreatePlayerTextDraw(playerid,93.000000, 356.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[10][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[10][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[10][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[10][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[10][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[10][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[10][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[10][playerid], 0);

	textQuantia[11][playerid] = CreatePlayerTextDraw(playerid,173.000000, 356.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[11][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[11][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[11][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[11][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[11][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[11][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[11][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[11][playerid], 0);

	textQuantia[12][playerid] = CreatePlayerTextDraw(playerid,254.000000, 356.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[12][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[12][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[12][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[12][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[12][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[12][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[12][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[12][playerid], 0);

	textQuantia[13][playerid] = CreatePlayerTextDraw(playerid,334.000000, 356.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[13][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[13][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[13][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[13][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[13][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[13][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[13][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[13][playerid], 0);

	textQuantia[14][playerid] = CreatePlayerTextDraw(playerid,414.000000, 356.000000, "N/A");
	PlayerTextDrawAlignment(playerid,textQuantia[14][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textQuantia[14][playerid], 437918272);
	PlayerTextDrawFont(playerid,textQuantia[14][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textQuantia[14][playerid], 0.100000, 0.899999);
	PlayerTextDrawColor(playerid,textQuantia[14][playerid], -892679425);
	PlayerTextDrawSetOutline(playerid,textQuantia[14][playerid], 1);
	PlayerTextDrawSetProportional(playerid,textQuantia[14][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textQuantia[14][playerid], 0);
}

stock createOpcoes(playerid, Float:x, Float:y) {

	destroyOpcoes(playerid);

	textOpcoes[0][playerid] = CreatePlayerTextDraw(playerid, x, y, "boxOpcoes");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[0][playerid], 0.500000, 9.899999);
	PlayerTextDrawColor(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawSetOutline(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawTextSize(playerid,textOpcoes[0][playerid], x + 98.000000, 0.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[0][playerid], 0);

	textOpcoes[6][playerid] = CreatePlayerTextDraw(playerid, x - 2.0000, y - 1.0000, "Escolha uma opcao~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[6][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[6][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[6][playerid], 0.190000, 0.899999);
	PlayerTextDrawColor(playerid,textOpcoes[6][playerid], -156);
	PlayerTextDrawSetOutline(playerid,textOpcoes[6][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[6][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[6][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[6][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[6][playerid], 230);
	PlayerTextDrawTextSize(playerid,textOpcoes[6][playerid], x + 99.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[6][playerid], 0);

	textOpcoes[1][playerid] = CreatePlayerTextDraw(playerid, x + 2.0000, y + 13.0000, "usar item");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[1][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[1][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[1][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[1][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[1][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[1][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[1][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[1][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[1][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[1][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[1][playerid], 1);

	textOpcoes[2][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+16.0000, "combinar");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[2][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[2][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[2][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[2][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[2][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[2][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[2][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[2][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[2][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[2][playerid], 1);

	textOpcoes[3][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+32.0000, "mover");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[3][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[3][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[3][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[3][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[3][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[3][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[3][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[3][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[3][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[3][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[3][playerid], 1);

	textOpcoes[4][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+48.0000, "negociar");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[4][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[4][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[4][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[4][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[4][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[4][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[4][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[4][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[4][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[4][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[4][playerid], 1);

	textOpcoes[5][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+48.0000+16.0000, "descartar");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[5][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[5][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[5][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[5][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[5][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[5][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[5][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[5][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[5][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[5][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[5][playerid], 1);

	textOpcoes[7][playerid] = CreatePlayerTextDraw(playerid, x + 85.0000, y - 2.0000, "X");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[7][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[7][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[7][playerid], 0.450000, 1.100000);
	PlayerTextDrawColor(playerid,textOpcoes[7][playerid], -16776961);
	PlayerTextDrawSetOutline(playerid,textOpcoes[7][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[7][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[7][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[7][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[7][playerid], 0);
	PlayerTextDrawTextSize(playerid,textOpcoes[7][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[7][playerid], 1);

	textOpcoes[8][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+48.0000+16.0000+16.0, "separar");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[8][playerid], 0);
	PlayerTextDrawFont(playerid,textOpcoes[8][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textOpcoes[8][playerid], 0.290000, 1.000000);
	PlayerTextDrawColor(playerid,textOpcoes[8][playerid], -1);
	PlayerTextDrawSetOutline(playerid,textOpcoes[8][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[8][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[8][playerid], 1);
	PlayerTextDrawUseBox(playerid,textOpcoes[8][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[8][playerid], -226);
	PlayerTextDrawTextSize(playerid,textOpcoes[8][playerid], x + 94.000000 + 2.0, 10.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[8][playerid], 1);

	for (new xp; xp != 9; xp++) {
	    PlayerTextDrawShow(playerid, textOpcoes[xp][playerid]);
	}
}