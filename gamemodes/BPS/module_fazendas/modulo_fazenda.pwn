
/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Project City
                              ® 2012 - 2016
                             Módulo: Fazendas
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_FBIZZES 		(100)
#define MAX_PLAYER_FAZENDAS (2)

enum fbInfo
{
	fbOwner[24],
	fbMessage[128],
	fbExtortion[MAX_PLAYER_NAME],
	Float:fbEntranceX,
	Float:fbEntranceY,
	Float:fbEntranceZ,
	fbDiscription[128],
	fbBuyPrice,
	fbEntranceCost,
	fbTill,
	fbDate,
	fbLocked,
	fbProducts,
	fbMaxProducts,
	fbProductsReq,
	fbPriceProd,
	fbPickupid,
	fbPaydays,
	fbPaydaysT,
	Text3D:fbLabelid,

	// Cofre
	bool: fbRoubado,
	fbRouboAnunciado,
	fbTempoRoubado,
	fbProtection,
	fbCofre,
	Float:
		fbCofreHealth,
	Text3D:
		fbCofreLabel,
};
new FBizzInfo[MAX_FBIZZES][fbInfo];

new Iterator:Fazendas<MAX_FBIZZES>;

new SelectFazendas[MAX_PLAYERS][MAX_FBIZZES];

new sacarFazenda[MAX_PLAYERS];

stock Fazenda_Create(Float:x, Float:y, Float:z, owner[] = "The State", discription[] = "Fazenda BPS", price = 1000000)
{
	new idx = Iter_Free(Fazendas);

	if (idx != -1)
	{
	    Iter_Add(Fazendas, idx);

	    format(FBizzInfo[idx][fbOwner], MAX_PLAYER_NAME, owner);
	    format(FBizzInfo[idx][fbExtortion], MAX_PLAYER_NAME, "Ninguém");
	    format(FBizzInfo[idx][fbMessage], 128, discription);

	    FBizzInfo[idx][fbEntranceX] = x;
	    FBizzInfo[idx][fbEntranceY] = y;
	    FBizzInfo[idx][fbEntranceZ] = z;

	    FBizzInfo[idx][fbBuyPrice] = price;
	    FBizzInfo[idx][fbEntranceCost] = 150;
	    FBizzInfo[idx][fbTill] = 0;
	    FBizzInfo[idx][fbLocked] = 0;
	    FBizzInfo[idx][fbProducts] = 0;
	    FBizzInfo[idx][fbMaxProducts] = 0;
	    FBizzInfo[idx][fbPriceProd] = 1;
	    FBizzInfo[idx][fbProductsReq] = 0;
	    FBizzInfo[idx][fbProtection] = 1;
	    FBizzInfo[idx][fbDate] = getdate();

	    FBizzInfo[idx][fbRoubado] 		 = false;
	    FBizzInfo[idx][fbCofreHealth]    = 100.0 + (FBizzInfo[idx][fbProtection] * 100.0);
	    FBizzInfo[idx][fbRouboAnunciado] = 0;

	    FBizzInfo[idx][fbCofre] = CreateDynamicObject(2332, 279.79730, 308.77884, 1002.79761,   0.00000, 0.00000, 89.44640, idx);

	    new gstring[256];

		format(gstring, sizeof gstring, "Cofre da fazenda\nDano: %.1f\n{FFFFFF}Use: /roubarfazenda", FBizzInfo[idx][fbCofreHealth]);
		FBizzInfo[idx][fbCofreLabel] = CreateDynamic3DTextLabel(gstring, 0xFFAA00BB, 279.79730, 308.77884, 1002.79761, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, idx);

		FBizzInfo[idx][fbPickupid] = CreateDynamicPickup(1579, 1, FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]);
		format(gstring, sizeof(gstring), "1", FBizzInfo[idx][fbMessage],FBizzInfo[idx][fbDiscription],FBizzInfo[idx][fbBuyPrice],(FBizzInfo[idx][fbMaxProducts]-FBizzInfo[idx][fbProducts]),FBizzInfo[idx][fbPriceProd]);
		FBizzInfo[idx][fbLabelid] = Create3DTextLabel(gstring,0xE6D4D1FF,FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]+0.5,20.0,0);

	 	Fazenda_Salvar(idx);

		Fazenda_UpdateLabel(idx);
	}
	return idx;
}

stock Fazenda_Destroy(idx)
{
	if (Iter_Contains(Fazendas, idx))
	{
	    Iter_Remove(Fazendas, idx);

	    DestroyPickup(FBizzInfo[idx][fbPickupid]);
	    Delete3DTextLabel(FBizzInfo[idx][fbLabelid]);

	    DestroyDynamicObject(FBizzInfo[idx][fbCofre]);
	    DestroyDynamic3DTextLabel(FBizzInfo[idx][fbCofreLabel]);

	    new files[75];
	    format(files, sizeof files, Pasta_FEmpresas, idx);

		if (fexist(files)) fremove(files);

		return 1;
	}
	return 0;
}

stock Fazenda_LoadAll()
{
	for(new idx; idx < MAX_FBIZZES; idx++)
		Fazenda_Load(idx);

	return Iter_Count(Fazendas);
}

stock Fazenda_SaveAll()
{
	foreach(new idx : Fazendas)
		Fazenda_Salvar(idx);
}

stock Fazenda_Load(idx)
{
	new files[75];
	new gstring[256];
    format(files, sizeof files, Pasta_FEmpresas, idx);
    if(DOF2_FileExists(files))
    {
        Iter_Add(Fazendas, idx);

		strmid(FBizzInfo[idx][fbOwner],DOF2_GetString(files, "Dono"),0,strlen(DOF2_GetString(files, "Dono")), 255);
		strmid(FBizzInfo[idx][fbMessage], DOF2_GetString(files, "Descricao"),0,strlen(DOF2_GetString(files, "Descricao")), 255);
		strmid(FBizzInfo[idx][fbExtortion],DOF2_GetString(files, "Extorcao"),0,strlen(DOF2_GetString(files, "Extorcao")), 255);
		FBizzInfo[idx][fbEntranceX] = DOF2_GetFloat(files, "EX");
	 	FBizzInfo[idx][fbEntranceY] = DOF2_GetFloat(files, "EY");
		FBizzInfo[idx][fbEntranceZ] = DOF2_GetFloat(files, "EZ");
		FBizzInfo[idx][fbBuyPrice] = DOF2_GetInt(files, "Preco");
		FBizzInfo[idx][fbEntranceCost] = DOF2_GetInt(files, "CustoEntrada");
		FBizzInfo[idx][fbTill] = DOF2_GetInt(files, "GranaFazenda");
		FBizzInfo[idx][fbLocked] = DOF2_GetInt(files, "Locked");
		FBizzInfo[idx][fbProducts] = DOF2_GetInt(files, "Produtos");
		FBizzInfo[idx][fbMaxProducts] = DOF2_GetInt(files, "MaxProdutos");
		FBizzInfo[idx][fbPriceProd] = DOF2_GetInt(files, "PrecoProdutos");
		FBizzInfo[idx][fbProductsReq] = DOF2_GetInt(files, "ProdutosRequeridos");
		FBizzInfo[idx][fbProtection] = DOF2_GetInt(files, "Protection");
		FBizzInfo[idx][fbDate] = DOF2_GetInt(files, "Date");
		FBizzInfo[idx][fbPaydays] = DOF2_GetInt(files, "Paydays");
		FBizzInfo[idx][fbPaydaysT] = DOF2_GetInt(files, "Paydayst");

		if (FBizzInfo[idx][fbPaydaysT] == 0)
		{
		    FBizzInfo[idx][fbPaydaysT] = gettime() + DAYS_RESET_PAYDAYS;

		    FBizzInfo[idx][fbPaydays] = 0;

		    Fazenda_Salvar(idx);
		}

	    FBizzInfo[idx][fbRoubado] 		 = false;
	    FBizzInfo[idx][fbCofreHealth]    = 100.0 + (FBizzInfo[idx][fbProtection] * 100.0);
	    FBizzInfo[idx][fbRouboAnunciado] = 0;

        FBizzInfo[idx][fbCofre] = CreateDynamicObject(2332, 279.79730, 308.77884, 1002.79761,   0.00000, 0.00000, 89.44640, idx);

		// Update na 3d text
		format(gstring, sizeof gstring, "Cofre da fazenda\nDano: %.1f\n{FFFFFF}Use: /roubarfazenda", FBizzInfo[idx][fbCofreHealth]);
		FBizzInfo[idx][fbCofreLabel] = CreateDynamic3DTextLabel(gstring, 0xFFAA00BB, 279.79730, 308.77884, 1002.79761, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, idx);

		if(!Fazenda_IsOwned(idx))
		{
		    FBizzInfo[idx][fbPickupid] = CreatePickup(1579, 1, FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]);

			format(gstring, sizeof(gstring),
			"{FFFFFF}Fazenda\n\
			{FFFFFF}A Venda por: {00FF00}%s {00BFFF}Cash\n\
			{FFFFFF}Nome: {00FFFF}%s\n\
			{FFFFFF}Fundos: {00FFFF}$%s\n\
			{FFFFFF}Produtos: {00FFFF}%d\n\
			{FFFFFF}Produtos Requeridos: {00FFFF}%d\n\
			{FFFFFF}Preço por produto: {00FFFF}$%s\n\n\
			{FFFFFF}Use {00FFFF}/comprarfazenda {FFFFFF}para comprá-la",
			FormatGrana(FBizzInfo[idx][fbBuyPrice]),
			FBizzInfo[idx][fbMessage],
			FormatGrana(FBizzInfo[idx][fbTill]),
			FBizzInfo[idx][fbProducts],
			FBizzInfo[idx][fbProductsReq],
			FormatGrana(FBizzInfo[idx][fbPriceProd]));

			FBizzInfo[idx][fbLabelid] = Create3DTextLabel(gstring,0xFFFFFFAA,FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]+0.5,20.0,0);
		}
		else
		{
		    FBizzInfo[idx][fbPickupid] = CreatePickup(1580, 1, FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]);
			format(gstring, sizeof(gstring),
			"{FFFFFF}Fazenda\n\
			{FFFFFF}Dono: {00AA00}%s\n\
			{FFFFFF}Nome: {00FFFF}%s\n\
			{FFFFFF}Fundos: {00FFFF}$%s\n\
			{FFFFFF}Produtos: {00FFFF}%d\n\
			{FFFFFF}Produtos Requeridos: {00FFFF}%d\n\
			{FFFFFF}Preço por produto: {00FFFF}$%s",
			FBizzInfo[idx][fbOwner],
			FBizzInfo[idx][fbMessage],
			FormatGrana(FBizzInfo[idx][fbTill]),
			FBizzInfo[idx][fbProducts],
			FBizzInfo[idx][fbProductsReq],
			FormatGrana(FBizzInfo[idx][fbPriceProd]));

			FBizzInfo[idx][fbLabelid] = Create3DTextLabel(gstring,0xFFFFFFAA,FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]+0.5,20.0,0);
		}

		if ((getdate() - FBizzInfo[idx][fbDate]) > 100) {
		    FBizzInfo[idx][fbDate] = getdate() + 3;
		    Fazenda_Salvar(idx);
		}
	}
}

stock Fazenda_IsOwned(idx)
{
	if (!strcmp(FBizzInfo[idx][fbOwner], "The State"))
	    return 0;

	return 1;
}

stock Fazenda_GetId(playerid)
{
	foreach(new idx : Fazendas)
	{
		if (IsPlayerInRangeOfPoint(playerid, 2.0, FBizzInfo[idx][fbEntranceX], FBizzInfo[idx][fbEntranceY], FBizzInfo[idx][fbEntranceZ]))
		{
		    return idx;
		}
	}
	return -1;
}

stock Fazenda_SetOwner(idx, owner[]) {

	format(FBizzInfo[idx][fbOwner], MAX_PLAYER_NAME, owner);

	Fazenda_Salvar(idx);

	Fazenda_UpdateLabel(idx);
}

stock Fazenda_IsOwner(idx, nickname[])
{
	if (!strcmp(FBizzInfo[idx][fbOwner], nickname)) return 1;

	return 0;
}

stock Fazenda_Count(playerid)
{
	new count;

	foreach(new idx : Fazendas)
		if (Fazenda_IsOwner(idx, PlayerName[playerid])) count++;

	return count;
}

stock Fazenda_CheckLimit(playerid)
{
	new count = Fazenda_Count(playerid);

	if (PlayerInfo[playerid][pVIP] < 1) {
		return 0;
	}

	if (count >= 1 && PlayerInfo[playerid][pVIP] < 6)
	    return 0;

	if (count >= 2 && PlayerInfo[playerid][pVIP] < 7)
	    return 0;

	if (count >= MAX_PLAYER_FAZENDAS)
	    return 0;

	return 1;
}

stock Fazenda_UpdateLabel(idx)
{
	static gstring[500];

	if(!Fazenda_IsOwned(idx))
	{
		format(gstring, sizeof(gstring),
		"{FFFFFF}Fazenda\n\
		{FFFFFF}A Venda por: {00FF00}%s {00BFFF}Cash\n\
		{FFFFFF}Nome: {00FFFF}%s\n\
		{FFFFFF}Fundos: {00FFFF}$%s\n\
		{FFFFFF}Produtos: {00FFFF}%d\n\
		{FFFFFF}Produtos Requeridos: {00FFFF}%d\n\
		{FFFFFF}Preço por produto: {00FFFF}$%s\n\n\
		{FFFFFF}Use {00FFFF}/comprarfazenda {FFFFFF}para comprá-la",
		FormatGrana(FBizzInfo[idx][fbBuyPrice]),
		FBizzInfo[idx][fbMessage],
		FormatGrana(FBizzInfo[idx][fbTill]),
		FBizzInfo[idx][fbProducts],
		FBizzInfo[idx][fbProductsReq],
		FormatGrana(FBizzInfo[idx][fbPriceProd]));

		Update3DTextLabelText(FBizzInfo[idx][fbLabelid], 0xFFFFFFAA, gstring);
	}
	else
	{
		format(gstring, sizeof(gstring),
		"{FFFFFF}Fazenda\n\
		{FFFFFF}Dono: {00AA00}%s\n\
		{FFFFFF}Nome: {00FFFF}%s\n\
		{FFFFFF}Fundos: {00FFFF}$%s\n\
		{FFFFFF}Produtos: {00FFFF}%d\n\
		{FFFFFF}Produtos Requeridos: {00FFFF}%d\n\
		{FFFFFF}Preço por produto: {00FFFF}$%s",
		FBizzInfo[idx][fbOwner],
		FBizzInfo[idx][fbMessage],
		FormatGrana(FBizzInfo[idx][fbTill]),
		FBizzInfo[idx][fbProducts],
		FBizzInfo[idx][fbProductsReq],
		FormatGrana(FBizzInfo[idx][fbPriceProd]));

        Update3DTextLabelText(FBizzInfo[idx][fbLabelid], 0xFFFFFFAA, gstring);
	}
}

stock Fazenda_Salvar(idx)
{
	if (!Iter_Contains(Fazendas, idx))
	    return 0;

	new files[75];
	format(files, sizeof files, Pasta_FEmpresas, idx);

	if(!DOF2_FileExists(files))
	    DOF2_CreateFile(files);

	DOF2_SetString(files, "Dono", FBizzInfo[idx][fbOwner]);
	DOF2_SetString(files, "Descricao", FBizzInfo[idx][fbMessage]);
	DOF2_SetString(files, "Extorcao", FBizzInfo[idx][fbExtortion]);
	DOF2_SetFloat(files, "EX", FBizzInfo[idx][fbEntranceX]);
	DOF2_SetFloat(files, "EY", FBizzInfo[idx][fbEntranceY]);
	DOF2_SetFloat(files, "EZ", FBizzInfo[idx][fbEntranceZ]);
	DOF2_SetInt(files, "Preco", FBizzInfo[idx][fbBuyPrice]);
	DOF2_SetInt(files, "CustoEntrada", FBizzInfo[idx][fbEntranceCost]);
	DOF2_SetInt(files, "GranaFazenda", FBizzInfo[idx][fbTill]);
	DOF2_SetInt(files, "Locked", FBizzInfo[idx][fbLocked]);
	DOF2_SetInt(files, "Produtos", FBizzInfo[idx][fbProducts]);
	DOF2_SetInt(files, "MaxProdutos", FBizzInfo[idx][fbMaxProducts]);
	DOF2_SetInt(files, "PrecoProdutos", FBizzInfo[idx][fbPriceProd]);
	DOF2_SetInt(files, "ProdutosRequeridos", FBizzInfo[idx][fbProductsReq]);
	DOF2_SetInt(files, "Protection", FBizzInfo[idx][fbProtection]);
	DOF2_SetInt(files, "Date", FBizzInfo[idx][fbDate]);
	DOF2_SetInt(files, "Paydays", FBizzInfo[idx][fbPaydays]);
	DOF2_SetInt(files, "Paydayst", FBizzInfo[idx][fbPaydaysT]);
	DOF2_SaveFile();

	return 1;
}

CMD:ajudafazenda(playerid)
{
	MEGAString[0] = EOS;

	strcat(MEGAString, "\n\n{FF0000}________________________| AJUDA FAZENDA |________________________\n");

	strcat(MEGAString, "\n{8B8A8A}Comandos disponíveis:\n");

    strcat(MEGAString, "\n{FFFFFF}• /minhasfazendas 			{8B8A8A}(Para ver suas fazendas)\n");
	strcat(MEGAString, "{FFFFFF}• /infofazenda 				{8B8A8A}(Para ver as informações de sua fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /nomefazenda 			{8B8A8A}(Para alterar o nome da sua fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /extorsaofazenda 			{8B8A8A}(A pessoa que for a 'extorsão' ganhará um lucro por minuto)\n");
	strcat(MEGAString, "{FFFFFF}• /precoprodutofazenda 		{8B8A8A}(Quantos pagará por produto na fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /pedirprodutosfazenda 		{8B8A8A}(Para pedir para algum caminhoneiro lhe trazer produtos)\n");
	strcat(MEGAString, "{FFFFFF}• /chave 				{8B8A8A}(Para abrir/fechar sua fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /venderfazenda 			{8B8A8A}(Para vender sua fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /sacarfazenda 			{8B8A8A}(Para sacar os lucros da sua fazenda)\n");
	strcat(MEGAString, "{FFFFFF}• /depositarfazenda 			{8B8A8A}(Para depositar na sua fazenda para pagar por produtos)\n");
	strcat(MEGAString, "{FFFFFF}• /melhorarcofre 			{8B8A8A}(Para melhorar o cofre de sua fazenda)\n");

	strcat(MEGAString, "\n{8B8A8A}Funcionamento:\n");

	strcat(MEGAString, "\n{FFFFFF}• A fazenda recebe $50.000 a cada 1 minuto, ou seja, $25.000 cada produto.\n");
	strcat(MEGAString, "• A fazenda usa 2 de produtos a cada 1 minuto.\n");
	strcat(MEGAString, "• A 'Extorsão' da fazenda recebe na conta $200 por minuto\n");

	strcat(MEGAString, "\n{8B8A8A}Dicas:\n");

	strcat(MEGAString, "\n{FFFFFF}• De acordo com os ganhos o total que você deverá pagar por produto é:\n");
	strcat(MEGAString, "de $14.500 á $18.000 por produto para os Caminhoneiros\n");
	strcat(MEGAString, "* OBS: Retire sempre a grana da sua fazenda para evitar roubos de criminosos\n");

	strcat(MEGAString, "\n{FF0000}_________________________________________________________________\n\n");

	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "Ajuda Fazenda", MEGAString, "Fechar", "");
	return 1;
}

CMD:criarfazenda(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3001) return SendClientMessage(playerid, -1, "Você não pode usar este comando!");

	if (sscanf(params, "d", params[0]))
	    return SendClientMessage(playerid, -1, "Use: /criarfazenda [preço]");

	static
	    Float:x,
	    Float:y,
	    Float:z;

	GetPlayerPos(playerid, x, y, z);

	new idx = Fazenda_Create(x, y, z, .price = params[0]);

	if (idx != -1)
	{
	    SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você criou uma fazenda neste local.");
	} else {
	    SendClientMessage(playerid, -1, "Limite de fazendas excedido.");
	}

	return 1;
}

CMD:destruirfazenda(playerid)
{
	if (PlayerInfo[playerid][pAdmin] < 3001) {
 		return SendClientMessage(playerid, -1, "Você não pode usar este comando!");
	}

	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

    if (Fazenda_Destroy(fazendaid))
        SendClientMessage(playerid, COLOR_LIGHTBLUE, "Fazenda destruida com sucesso.");
	else
        SendClientMessage(playerid, COLOR_LIGHTBLUE, "Não foi possível destruir esta fazenda.");

	return 1;
}

CMD:minhasfazendas(playerid)
{
	new string_emp[128];

	new count;

    MEGAString[0] = EOS;

	strcat(MEGAString, "Fazenda ID\tDono\tProdutos req.\tPreço prod.\n");

	foreach(new e : Fazendas)
	{
	    if (!Fazenda_IsOwner(e, PlayerName[playerid])) continue;

 		format(string_emp, sizeof (string_emp), "Fazenda %02d\t%s\t%d\t$%d\n", e, FBizzInfo[e][fbOwner], FBizzInfo[e][fbProductsReq], FBizzInfo[e][fbPriceProd]);
   		strcat(MEGAString, string_emp);

		SelectFazendas[playerid][count] = e;

		count++;
	}

	if (!count)
	    return SendClientMessage(playerid, COLOR_GREY, "Você não possui nenhuma fazenda.");

	ShowPlayerDialog(playerid, 7254, DIALOG_STYLE_TABLIST_HEADERS, "Localizar Fazenda", MEGAString, "Selecionar", "Voltar");

	return 1;
}

CMD:nomefazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if(isnull(params))
	{
		SendClientMessage(playerid, -1, "Use: /nomefazenda [nome]");
		return 1;
	}

	if(Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	{
	    new string[144];

	    format(string, sizeof(string), "FAZENDA %d: nome mudado para {00FFFF}%s", fazendaid, params);
		SendClientMessage(playerid, -1, string);
		strmid(FBizzInfo[fazendaid][fbMessage], params, 0, strlen(params), 255);

	 	Fazenda_Salvar(fazendaid);

		Fazenda_UpdateLabel(fazendaid);
	} else {
	    SendClientMessage(playerid, -1, "Essa fazenda não é sua!");
	}

	return 1;
}

CMD:precoprodutofazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (!Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	    return SendClientMessage(playerid, -1, "Essa fazenda não é sua.");

	new amount;
	if(sscanf(params, "d", amount))
		return SendClientMessage(playerid, -1, "Use: /precoprodutofazenda [Preço por produto]");

	if(amount < 10000 || amount > 18000)
		return SendClientMessage(playerid, COLOR_WHITE, "A quantia mínima é $10.000, a quantia máxima é $18.000.");

	new string[50];

    FBizzInfo[fazendaid][fbPriceProd] = amount;

	format(string, sizeof(string), "FAZENDA: Comprará produtos por $%s.", FormatGrana(FBizzInfo[fazendaid][fbPriceProd]));
	SendClientMessage(playerid, COLOR_WHITE, string);

 	Fazenda_Salvar(fazendaid);

	Fazenda_UpdateLabel(fazendaid);

	return 1;
}

CMD:pedirprodutosfazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1) return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (!Fazenda_IsOwner(fazendaid, PlayerName[playerid])) return SendClientMessage(playerid, -1, "Essa fazenda não é sua.");

	new amount;
	if (sscanf(params, "d", amount)) return SendClientMessage(playerid, -1, "Use: /pedirprodutosfazenda [Quantidade a pedir]");

	if (amount < 0 || amount > 20000) return SendClientMessage(playerid, -1, "A quantia mínima é 1, a quantia máxima é 20.000.");

	if (FBizzInfo[fazendaid][fbProducts] > 20000) return SendClientMessage(playerid, -1, "A fazenda já está com 20.000 produtos ou mais, espere abaixar para pedir.");

	new string[75];

	FBizzInfo[fazendaid][fbProductsReq] = amount;

	format(string, sizeof(string), "FAZENDA: Essa fazenda agora está precisando de %d produtos.", FBizzInfo[fazendaid][fbProductsReq]);
	SendClientMessage(playerid, COLOR_WHITE, string);

 	Fazenda_Salvar(fazendaid);

	Fazenda_UpdateLabel(fazendaid);

	return 1;
}

CMD:extorsaofazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (!Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	    return SendClientMessage(playerid, -1, "Essa fazenda não é sua.");

	if(sscanf(params, "d", giveplayerid))
	{
	    SendClientMessage(playerid, -1, "Use: /extorsaofazenda [ID do Player] (ou 555 para Ninguém)");
	    return true;
	}
	new string[128];
	if(giveplayerid == 555)
	{
		format(string, sizeof(string), "Novo dono da Extorsão de sua Fazenda: %s", FBizzInfo[fazendaid][fbExtortion]);
		SendClientMessage(playerid, COLOR_WHITE, string);

		format(FBizzInfo[fazendaid][fbExtortion], 24, "Ninguém");

	 	Fazenda_Salvar(fazendaid);

		Fazenda_UpdateLabel(fazendaid);
		return 1;
	}
	if(IsPlayerConnected(giveplayerid))
	{
      	format(string, sizeof(string), "* %s está na extorsão dessa Fazenda.", PlayerName[giveplayerid]);
	    SendClientMessage(playerid, COLOR_LIGHTBLUE, string);

     	format(string, sizeof(string), "* Agora você está na Extorsão da Fazenda de %s.",PlayerName[playerid]);
      	SendClientMessage(giveplayerid, COLOR_LIGHTBLUE, string);

		format(string, sizeof(string), "Novo dono da Extorsão: %s", PlayerName[giveplayerid]);
		SendClientMessage(playerid, COLOR_WHITE, string);

		format(FBizzInfo[fazendaid][fbExtortion], 24, PlayerName[giveplayerid]);

	 	Fazenda_Salvar(fazendaid);

		Fazenda_UpdateLabel(fazendaid);
	} else {
	    SendClientMessage(playerid, -1, "O Jogador esta offline !");
	}
	return 1;
}

CMD:sacarfazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (!Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	    return SendClientMessage(playerid, -1, "Essa fazenda não é sua.");

	new quant;
    new string[128];
	if(sscanf(params, "d", quant))
	{
		format(string, sizeof(string), "  Você tem $%s no cofre da fazenda.", FormatGrana(FBizzInfo[fazendaid][fbTill]));
		SendClientMessage(playerid, COLOR_GRAD3, string);
		SendClientMessage(playerid, -1, "Use: /sacarfazenda [quantidade]");
		return 1;
	}

	if(quant > FBizzInfo[fazendaid][fbTill] || quant < 1)
		return SendClientMessage(playerid, -1, "Você nao tem essa quantia em sua Fazenda.");

	GivePlayerMoney(playerid, quant);

	FBizzInfo[fazendaid][fbTill] -= quant;

	format(string, sizeof(string), "  Você retirou $%s de sua fazenda - restante: $%s ", FormatGrana(quant), FormatGrana(FBizzInfo[fazendaid][fbTill]));
	SendClientMessage(playerid, COLOR_YELLOW, string);

	Fazenda_Salvar(fazendaid);

	Fazenda_UpdateLabel(fazendaid);

	return 1;
}

CMD:depositarfazenda(playerid, params[])
{
	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (!Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	    return SendClientMessage(playerid, -1, "Essa fazenda não é sua.");

	new quant;
    new string[128];
	if(sscanf(params, "d", quant))
	{
		format(string, sizeof(string), "  Você tem $%s no cofre da fazenda.", FormatGrana(FBizzInfo[fazendaid][fbTill]));
		SendClientMessage(playerid, COLOR_GRAD3, string);
		SendClientMessage(playerid, -1, "Use: /depositarfazenda [quantidade]");
		return 1;
	}

	if(quant > GetPlayerMoney(playerid) || quant < 1)
		return SendClientMessage(playerid, -1, "Você nao tem essa quantia de dinheiro em mãos.");

	GivePlayerMoney(playerid, -quant);

	FBizzInfo[fazendaid][fbTill] += quant;

	format(string, sizeof(string), "  Você guardou $%s nessa fazenda. Novo saldo do cofre: $%s ", FormatGrana(quant), FormatGrana(FBizzInfo[fazendaid][fbTill]));
	SendClientMessage(playerid, COLOR_YELLOW, string);

	Fazenda_Salvar(fazendaid);

	Fazenda_UpdateLabel(fazendaid);

	return 1;
}

CMD:comprarfazenda(playerid, params[])
{
	new string[55];

	if (PlayerInfo[playerid][pVIP] < 1) return SendClientMessage(playerid, -1, "Apenas jogadores VIP+ podem comprar fazenda.");

	new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (Fazenda_IsOwned(fazendaid))
        return SendClientMessage(playerid, -1, "Esta fazenda já possui um dono.");

	new count = Fazenda_Count(playerid);

	if (count >= 1 && PlayerInfo[playerid][pVIP] < 6)
	    return SendClientMessage(playerid, -1, "Apenas jogadores SÓCIO-GOLD+ pode ter mais de uma fazenda.");

	if (count >= 2 && PlayerInfo[playerid][pVIP] < 7)
	    return SendClientMessage(playerid, -1, "Apenas jogadores SÓCIO-PLATINA+ pode ter mais de duas fazendas.");

	if (count >= MAX_PLAYER_FAZENDAS)
	    return SendClientMessage(playerid, -1, "Você já excedeu o limite de fazendas por conta.");

	if (PlayerInfo[playerid][pCashVip] >= FBizzInfo[fazendaid][fbBuyPrice])
	{
		if (gettime() > FBizzInfo[fazendaid][fbPaydaysT])
		{
		    FBizzInfo[fazendaid][fbPaydaysT] = gettime() + DAYS_RESET_PAYDAYS;

		    FBizzInfo[fazendaid][fbPaydays] = 0;
		}

		FBizzInfo[fazendaid][fbLocked] = 0;
		PlayerInfo[playerid][pCashVip] -= FBizzInfo[fazendaid][fbBuyPrice];
		SendClientMessage(playerid, -1, "Parabéns você comprou uma {00FFFF}fazenda{FFFFFF}, use {00FFFF}/ajudafazenda {FFFFFF}para mais informações!");

		PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);

		FBizzInfo[fazendaid][fbDate] = getdate() + 3;

		Fazenda_SetOwner(fazendaid, PlayerName[playerid]);

		format(string, sizeof(string), "%s comprou a fazenda (ID: %d)", PlayerName[playerid], fazendaid);
		server_log("fazendas", string);
	} else {
		SendClientMessage(playerid, -1, "Você não tem cash suficiente para comprar a fazenda.");
	}
	return 1;
}

CMD:venderfazenda(playerid, params[])
{
    new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if(Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	{
	    new string[75];
		GivePlayerMoney(playerid,FBizzInfo[fazendaid][fbBuyPrice]/2);
		format(string, sizeof(string), "~w~Parabens~n~ Voce vendeu a fazenda por ~n~~g~R$%d", FBizzInfo[fazendaid][fbBuyPrice]/2);
		FBizzInfo[fazendaid][fbLocked] = 0;
		PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		GameTextForPlayer(playerid, string, 10000, 3);

		Fazenda_SetOwner(fazendaid, "The State");

		format(string, sizeof(string), "%s vendeu sua Fazenda ID: %d", PlayerName[playerid], fazendaid);
		server_log("fempresas", string);
	} else {
	    SendClientMessage(playerid, -1, "Essa fazenda não é sua!");
	}
	return 1;
}

CMD:infofazenda(playerid, params[])
{
    new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if(Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	{
		PrintFBizInfo(playerid, fazendaid);
	} else {
	    SendClientMessage(playerid, -1, "Essa fazenda não é sua!");
	}
	return 1;
}

CMD:entradafazenda(playerid, params[])
{
    new quant;

    new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if(sscanf(params, "d", quant))
	{
		return SendClientMessage(playerid, -1, "Use: /entradadafazenda [preço]");
	}
	if(quant < 1 || quant > 5000)
		return SendClientMessage(playerid, COLOR_WHITE, "Preço da entrada mínimo R$1, máximo R$5.000.");

	new string[55];
	if (Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	{
		FBizzInfo[fazendaid][fbEntranceCost] = quant;

		format(string, sizeof(string), "Entrada Definida Para: R$%d.", FBizzInfo[fazendaid][fbEntranceCost]);
		SendClientMessage(playerid, COLOR_WHITE, string);

	 	Fazenda_Salvar(fazendaid);

		Fazenda_UpdateLabel(fazendaid);
 	} else {
	    SendClientMessage(playerid, -1, "Essa fazenda não é sua!");
	}
	return true;
}

CMD:melhorarcofre(playerid) {

	if (Fazenda_Count(playerid) == 0) {
		return SendClientMessage(playerid, -1, "Você não possui uma fazenda.");
	}

    new fazendaid = Fazenda_GetId(playerid);

	if (fazendaid == -1)
	    return SendClientMessage(playerid, -1, "Você não está perto de nenhuma fazenda.");

	if (Fazenda_IsOwner(fazendaid, PlayerName[playerid]))
	{
		new string[128];

		MEGAString[0] = EOS;

		strcat(MEGAString, "Nível da proteção\tCusto\tAcréscimo de proteção\n");

		for(new idx = 1; idx < 11; idx++) {
		    format(string, sizeof string, "Proteção nível %d\t{00AA00}$%s\t{00DDFF}+%.1f\n", idx, FormatGrana(idx * 650000), idx * 100.0);
		    strcat(MEGAString, string);
		}
		ShowPlayerDialog(playerid, 5252, DIALOG_STYLE_TABLIST_HEADERS, "Proteção para o cofre de sua fazenda", MEGAString, "Comprar", "Cancelar");
 	} else {
	    SendClientMessage(playerid, -1, "Essa fazenda não é sua!");
	}

  	return 1;
}
