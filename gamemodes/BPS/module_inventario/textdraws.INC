new PlayerText:textInventory		[9][MAX_PLAYERS];
new PlayerText:textItemPreview		[15][MAX_PLAYERS];
new PlayerText:textQuantia			[15][MAX_PLAYERS];
new PlayerText:textOpcoes			[8][MAX_PLAYERS];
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

	for (new xp; xp != 8; xp++) {
	    PlayerTextDrawDestroy(playerid, textOpcoes[xp][playerid]);
	    textOpcoes[xp][playerid] = PlayerText:-1;
	}
}

serverCallback: createPlayerInventory(playerid)
{
	textInventory[0][playerid] = CreatePlayerTextDraw(playerid, 244.999938, 95.422218, "_");
	PlayerTextDrawLetterSize(playerid, textInventory[0][playerid], 0.361000, 33.644454);
	PlayerTextDrawTextSize(playerid, textInventory[0][playerid], 0.000000, 446.000000);
	PlayerTextDrawAlignment(playerid, textInventory[0][playerid], 2);
	PlayerTextDrawColor(playerid, textInventory[0][playerid], -1);
	PlayerTextDrawUseBox(playerid, textInventory[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid, textInventory[0][playerid], 84215193);
	PlayerTextDrawSetShadow(playerid, textInventory[0][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textInventory[0][playerid], 255);
	PlayerTextDrawFont(playerid, textInventory[0][playerid], 1);
	PlayerTextDrawSetProportional(playerid, textInventory[0][playerid], 1);

	textInventory[1][playerid] = CreatePlayerTextDraw(playerid, 47.000080, 87.540672, "Inventario de Theus_Crazzy");
	PlayerTextDrawLetterSize(playerid, textInventory[1][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[1][playerid], 503.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textInventory[1][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[1][playerid], -252776705);
	PlayerTextDrawSetShadow(playerid, textInventory[1][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[1][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[1][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[1][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[1][playerid], 1);

	textInventory[2][playerid] = CreatePlayerTextDraw(playerid, 201.200073, 380.000000, "~<~");
	PlayerTextDrawLetterSize(playerid, textInventory[2][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[2][playerid], 208.429000, 10.749996);
	PlayerTextDrawAlignment(playerid, textInventory[2][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[2][playerid], -252776705);
	PlayerTextDrawUseBox(playerid, textInventory[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid, textInventory[2][playerid], 255);
	PlayerTextDrawSetShadow(playerid, textInventory[2][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[2][playerid], 1);
	PlayerTextDrawBoxColor(playerid, textInventory[2][playerid], 0x00000000);
	PlayerTextDrawBackgroundColor(playerid, textInventory[2][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[2][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[2][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[2][playerid], 1);

	textInventory[3][playerid] = CreatePlayerTextDraw(playerid, 286.000000, 380.000000, "~>~");
	PlayerTextDrawLetterSize(playerid, textInventory[3][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[3][playerid], 294.228790, 10.749996);
	PlayerTextDrawAlignment(playerid, textInventory[3][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[3][playerid], -252776705);
	PlayerTextDrawUseBox(playerid, textInventory[3][playerid], 1);
	PlayerTextDrawBoxColor(playerid, textInventory[3][playerid], 0x00000000);
	PlayerTextDrawSetShadow(playerid, textInventory[3][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[3][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[3][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[3][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[3][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[3][playerid], 1);

	textInventory[4][playerid] = CreatePlayerTextDraw(playerid, 223.035888, 381.229553, "PAGINA 1 - 5");
	PlayerTextDrawLetterSize(playerid, textInventory[4][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[4][playerid], 503.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textInventory[4][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[4][playerid], -252776705);
	PlayerTextDrawSetShadow(playerid, textInventory[4][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[4][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[4][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[4][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[4][playerid], 1);

	textInventory[5][playerid] = CreatePlayerTextDraw(playerid, 454.902618, 85.418487, "X");
	PlayerTextDrawLetterSize(playerid, textInventory[5][playerid], 0.417999, 1.898666);
	PlayerTextDrawTextSize(playerid, textInventory[5][playerid], 467.000000, 10.000000);
	PlayerTextDrawAlignment(playerid, textInventory[5][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[5][playerid], -535817985);
	PlayerTextDrawSetShadow(playerid, textInventory[5][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[5][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[5][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[5][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[5][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[5][playerid], 1);

	textInventory[6][playerid] = CreatePlayerTextDraw(playerid, 51.502582, 382.473815, "ORGANIZAR");
	PlayerTextDrawLetterSize(playerid, textInventory[6][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[6][playerid], 10.000000, 49.000000);
	PlayerTextDrawAlignment(playerid, textInventory[6][playerid], 2);
	PlayerTextDrawColor(playerid, textInventory[6][playerid], 695330303);
	PlayerTextDrawSetShadow(playerid, textInventory[6][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[6][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[6][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[6][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[6][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[6][playerid], 1);

	textInventory[7][playerid] = CreatePlayerTextDraw(playerid, 245.702484, 87.540634, "ITENS: ~w~65/75");
	PlayerTextDrawLetterSize(playerid, textInventory[7][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[7][playerid], 503.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textInventory[7][playerid], 1);
	PlayerTextDrawColor(playerid, textInventory[7][playerid], -252776705);
	PlayerTextDrawSetShadow(playerid, textInventory[7][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[7][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[7][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[7][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[7][playerid], 1);

	textInventory[8][playerid] = CreatePlayerTextDraw(playerid, 436.702484, 383.073760, "NEGOCIAR");
	PlayerTextDrawLetterSize(playerid, textInventory[8][playerid], 0.200999, 1.359407);
	PlayerTextDrawTextSize(playerid, textInventory[8][playerid], 10.000000, 44.000000);
	PlayerTextDrawAlignment(playerid, textInventory[8][playerid], 2);
	PlayerTextDrawColor(playerid, textInventory[8][playerid], -1880351062);
	PlayerTextDrawSetShadow(playerid, textInventory[8][playerid], 0);
	PlayerTextDrawSetOutline(playerid, textInventory[8][playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, textInventory[8][playerid], 724249497);
	PlayerTextDrawFont(playerid, textInventory[8][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textInventory[8][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textInventory[8][playerid], 1);

	// Itens Preview
	textItemPreview[0][playerid] = createPlayerTextPreview(playerid, 0, 26.800010, 106.999954, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[0][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[0][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[0][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[0][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[0][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[0][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[0][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[0][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[0][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[0][playerid], 1);

	textItemPreview[1][playerid] = createPlayerTextPreview(playerid, 1, 113.532615, 106.999954, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[1][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[1][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[1][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[1][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[1][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[1][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[1][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[1][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[1][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[1][playerid], 1);

	textItemPreview[2][playerid] = createPlayerTextPreview(playerid, 2, 200.198730, 106.999954, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[2][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[2][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[2][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[2][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[2][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[2][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[2][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[2][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[2][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[2][playerid], 1);

	textItemPreview[3][playerid] = createPlayerTextPreview(playerid, 3, 286.765502, 106.999923, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[3][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[3][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[3][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[3][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[3][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[3][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[3][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[3][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[3][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[3][playerid], 1);

	textItemPreview[4][playerid] = createPlayerTextPreview(playerid, 4, 373.398895, 106.999923, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[4][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[4][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[4][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[4][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[4][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[4][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[4][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[4][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[4][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[4][playerid], 1);

	textItemPreview[5][playerid] = createPlayerTextPreview(playerid, 5, 26.800010, 195.803771, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[5][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[5][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[5][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[5][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[5][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[5][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[5][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[5][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[5][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[5][playerid], 1);

	textItemPreview[6][playerid] = createPlayerTextPreview(playerid, 6, 113.532615, 196.003784, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[6][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[6][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[6][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[6][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[6][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[6][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[6][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[6][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[6][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[6][playerid], 1);

	textItemPreview[7][playerid] = createPlayerTextPreview(playerid, 7, 200.198730, 195.803771, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[7][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[7][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[7][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[7][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[7][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[7][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[7][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[7][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[7][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[7][playerid], 1);

	textItemPreview[8][playerid] = createPlayerTextPreview(playerid, 8, 286.765502, 195.803741, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[8][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[8][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[8][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[8][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[8][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[8][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[8][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[8][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[8][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[8][playerid], 1);

	textItemPreview[9][playerid] = createPlayerTextPreview(playerid, 9, 373.398895, 195.803741, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[9][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[9][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[9][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[9][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[9][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[9][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[9][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[9][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[9][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[9][playerid], 1);

	textItemPreview[10][playerid] = createPlayerTextPreview(playerid, 10, 26.800010, 284.909210, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[10][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[10][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[10][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[10][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[10][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[10][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[10][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[10][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[10][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[10][playerid], 1);

	textItemPreview[11][playerid] = createPlayerTextPreview(playerid, 11, 113.532615, 284.809204, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[11][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[11][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[11][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[11][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[11][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[11][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[11][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[11][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[11][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[11][playerid], 1);

	textItemPreview[12][playerid] = createPlayerTextPreview(playerid, 12, 200.198730, 284.709197, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[12][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[12][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[12][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[12][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[12][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[12][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[12][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[12][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[12][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[12][playerid], 1);

	textItemPreview[13][playerid] = createPlayerTextPreview(playerid, 13, 286.765502, 284.809173, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[13][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[13][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[13][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[13][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[13][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[13][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[13][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[13][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[13][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[13][playerid], 1);

	textItemPreview[14][playerid] = createPlayerTextPreview(playerid, 14, 373.398895, 284.709167, "modelpreview");
	PlayerTextDrawTextSize(playerid, textItemPreview[14][playerid], 86.000000, 88.000000);
	PlayerTextDrawAlignment(playerid, textItemPreview[14][playerid], 1);
	PlayerTextDrawColor(playerid, textItemPreview[14][playerid], -1);
	PlayerTextDrawSetShadow(playerid, textItemPreview[14][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textItemPreview[14][playerid], 134744217);
	PlayerTextDrawFont(playerid, textItemPreview[14][playerid], 5);
	PlayerTextDrawSetProportional(playerid, textItemPreview[14][playerid], 0);
	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[14][playerid], 2894);
	PlayerTextDrawSetPreviewRot(playerid, textItemPreview[14][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetSelectable(playerid,textItemPreview[14][playerid], 1);

	// Itens Quantidades
	textQuantia[0][playerid] = CreatePlayerTextDraw(playerid, 110.835899, 183.292419, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[0][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[0][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[0][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[0][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[0][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[0][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[0][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[0][playerid], 1);

	textQuantia[1][playerid] = CreatePlayerTextDraw(playerid, 198.169189, 184.122070, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[1][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[1][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[1][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[1][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[1][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[1][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[1][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[1][playerid], 1);

	textQuantia[2][playerid] = CreatePlayerTextDraw(playerid, 284.502471, 184.536895, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[2][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[2][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[2][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[2][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[2][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[2][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[2][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[2][playerid], 1);

	textQuantia[3][playerid] = CreatePlayerTextDraw(playerid, 370.835784, 184.536895, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[3][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[3][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[3][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[3][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[3][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[3][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[3][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[3][playerid], 1);

	textQuantia[4][playerid] = CreatePlayerTextDraw(playerid, 458.169158, 184.122100, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[4][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[4][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[4][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[4][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[4][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[4][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[4][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[4][playerid], 1);

	textQuantia[5][playerid] = CreatePlayerTextDraw(playerid, 111.169166, 273.307220, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[5][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[5][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[5][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[5][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[5][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[5][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[5][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[5][playerid], 1);

	textQuantia[6][playerid] = CreatePlayerTextDraw(playerid, 197.502487, 273.307220, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[6][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[6][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[6][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[6][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[6][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[6][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[6][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[6][playerid], 1);

	textQuantia[7][playerid] = CreatePlayerTextDraw(playerid, 284.502502, 273.307189, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[7][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[7][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[7][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[7][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[7][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[7][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[7][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[7][playerid], 1);

	textQuantia[8][playerid] = CreatePlayerTextDraw(playerid, 371.169158, 273.307189, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[8][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[8][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[8][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[8][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[8][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[8][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[8][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[8][playerid], 1);

	textQuantia[9][playerid] = CreatePlayerTextDraw(playerid, 457.835845, 273.307220, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[9][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[9][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[9][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[9][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[9][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[9][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[9][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[9][playerid], 1);

	textQuantia[10][playerid] = CreatePlayerTextDraw(playerid, 111.169174, 361.662658, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[10][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[10][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[10][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[10][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[10][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[10][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[10][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[10][playerid], 1);

	textQuantia[11][playerid] = CreatePlayerTextDraw(playerid, 197.835830, 361.662658, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[11][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[11][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[11][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[11][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[11][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[11][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[11][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[11][playerid], 1);

	textQuantia[12][playerid] = CreatePlayerTextDraw(playerid, 284.835845, 362.492309, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[12][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[12][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[12][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[12][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[12][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[12][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[12][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[12][playerid], 1);

	textQuantia[13][playerid] = CreatePlayerTextDraw(playerid, 371.835906, 362.907165, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[13][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[13][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[13][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[13][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[13][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[13][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[13][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[13][playerid], 1);

	textQuantia[14][playerid] = CreatePlayerTextDraw(playerid, 457.902648, 362.492340, "N/A");
	PlayerTextDrawLetterSize(playerid, textQuantia[14][playerid], 0.100666, 0.961480);
	PlayerTextDrawTextSize(playerid, textQuantia[14][playerid], 502.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, textQuantia[14][playerid], 3);
	PlayerTextDrawColor(playerid, textQuantia[14][playerid], -1061109505);
	PlayerTextDrawSetShadow(playerid, textQuantia[14][playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, textQuantia[14][playerid], 724249497);
	PlayerTextDrawFont(playerid, textQuantia[14][playerid], 2);
	PlayerTextDrawSetProportional(playerid, textQuantia[14][playerid], 1);
}

stock createOpcoes(playerid, Float:x, Float:y)
{
	destroyOpcoes(playerid);

	textOpcoes[0][playerid] = CreatePlayerTextDraw(playerid, x, y, "_");
	PlayerTextDrawBackgroundColor(playerid,textOpcoes[0][playerid], 255);
	PlayerTextDrawFont(playerid,textOpcoes[0][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textOpcoes[0][playerid], 0.406332, 9.626070);
	PlayerTextDrawColor(playerid,textOpcoes[0][playerid], -1);
	PlayerTextDrawAlignment(playerid, textOpcoes[0][playerid], 2);
	PlayerTextDrawSetOutline(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textOpcoes[0][playerid], 0);
	PlayerTextDrawUseBox(playerid,textOpcoes[0][playerid], 1);
	PlayerTextDrawBoxColor(playerid,textOpcoes[0][playerid], 0x00000099);
	PlayerTextDrawTextSize(playerid,textOpcoes[0][playerid], x + 98.000000, 0.000000);
	PlayerTextDrawSetSelectable(playerid,textOpcoes[0][playerid], 0);

	textOpcoes[6][playerid] = CreatePlayerTextDraw(playerid, x - 2.0000, y - 1.0000, "Escolha uma opcao~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_~n~_");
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

	textOpcoes[4][playerid] = CreatePlayerTextDraw(playerid, x+2.0000, y+13.0000+48.0000, "separar");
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

	for (new xp; xp != 8; xp++) {
	    PlayerTextDrawShow(playerid, textOpcoes[xp][playerid]);
	}
}