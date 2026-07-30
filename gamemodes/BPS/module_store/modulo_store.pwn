/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Tia do cash
						 ==========================

\** -------------------------------------------------------------------------- **/

#define MAX_STORE_ANNOUNCE   (50)
#define DIALOG_STORE_CASH    (5484)
#define FILE_STORE_CASH      ("ArquivosBPS/store.ini")

enum
{
    STORE_TYPE_NONE,
	STORE_TYPE_CASH,
	STORE_TYPE_ITEM,
}

enum storeEnum {

	storeType,
	storeSeller[MAX_PLAYER_NAME],
	
	// STORE_TYPE_CASH
	storeCash,
	
	// Preço
	storePrice,
}
stock StoreInfo[MAX_STORE_ANNOUNCE][storeEnum];

stock Iterator:storeIter<MAX_STORE_ANNOUNCE>;

stock playerSelectedStore[MAX_PLAYERS][MAX_STORE_ANNOUNCE];

stock setStoreCash(cash, price, sender[], type = STORE_TYPE_CASH)
{
	new index = Iter_Free(storeIter);
	
	if ( index != -1 ) {
	
	    Iter_Add(storeIter, index);
	
	    StoreInfo[index][storeType]  = type;
	    
	    StoreInfo[index][storeCash]  = cash;
	    StoreInfo[index][storePrice] = price;
	    
	    format(StoreInfo[index][storeSeller], MAX_PLAYER_NAME, sender);
	
	    saveStore();
	
	    return 1;
	}
	return 0;
}

stock countPlayerStore(name[])
{
	new count;
	
	foreach(new index : storeIter)
	{
	    if (!strcmp(name, StoreInfo[index][storeSeller])) count++;
	}
	return count;
}

stock removePlayerStore(playerid)
{
	new playerRemoved;
	new string[75];

	for(new index; index < MAX_STORE_ANNOUNCE; index++) {

		if (!Iter_Contains(storeIter, index))
		    continue;

	    if (!strcmp(PlayerName[playerid], StoreInfo[index][storeSeller]))
		{
	        PlayerInfo[playerid][pCashVip] += StoreInfo[index][storeCash];
	        
	        Iter_Remove(storeIter, index);
	        
			format(string, sizeof string, "Tia do Cash: %s removeu seu anuncio de %d cash por $%s", PlayerName[playerid], StoreInfo[index][storeCash], FormatGrana(StoreInfo[index][storePrice]));
			server_log("store", string);
	        
	        playerRemoved = 1;
	        
			foreach(new x : Player) {

			    if (GetPVarInt(x, "playerStoreSelected") == index) {
			        ShowPlayerDialog(x, 0, DIALOG_STYLE_MSGBOX, " ", "{FF5500}Alguém comprou ou removeu o item que você estava comprando.", "Fechar", "");
                    SetPVarInt(x, "playerStoreSelected", -1);
				}
			}
	    }
	}
	
	
	if (playerRemoved)
	{
	    SendClientMessage(playerid, COLOR_LIGHTRED, " Você removeu todos seus anúncios!");
	    saveStore();
	} else {
	    SendClientMessage(playerid, COLOR_GREY, " Você não possui anúncio para remover.");
	}
}

stock saveStore()
{
	new string[75];
	new File:fileStore;
	
	fileStore = fopen(FILE_STORE_CASH, io_write);
	
	if (fileStore) {
	
		for(new index; index < MAX_STORE_ANNOUNCE; index++) {

			format(string, sizeof string, "%d|%s|%d|%d|%d\r\n", Iter_Contains(storeIter, index), StoreInfo[index][storeSeller], StoreInfo[index][storeType],
			StoreInfo[index][storeCash], StoreInfo[index][storePrice]);
			fwrite(fileStore, string);
		}
		fclose(fileStore);
	}
}

stock loadStore() {

	new string[5][24];
	new readString[75];
	new File:fileStore;

	fileStore = fopen(FILE_STORE_CASH, io_read);

	Iter_Clear(storeIter);

	if (fileStore) {

		for(new index; index < MAX_STORE_ANNOUNCE; index++) {

			fread(fileStore, readString);
			
			split(readString, string, '|');
			
			if (strval(string[0]) > 0) {
			    Iter_Add(storeIter, index);
			}
			
			format(StoreInfo[index][storeSeller], MAX_PLAYER_NAME, string[1]);
			
		    StoreInfo[index][storeType]  = strval(string[2]);

		    StoreInfo[index][storeCash]  = strval(string[3]);
		    StoreInfo[index][storePrice] = strval(string[4]);
		}
		fclose(fileStore);
	}
}

stock showPlayerStore(playerid)
{
	if (PlayerInfo[playerid][pAdmin] > 2) {
		ShowPlayerDialog(playerid, DIALOG_STORE_CASH + 1, DIALOG_STYLE_LIST, "Menu loja", "Anúncios de cash\nAnunciar venda de cash\nRemover meus anúncios\n{FF0000}Remover anúncio de player", "Selecionar", "Cancelar");
	} else {
		ShowPlayerDialog(playerid, DIALOG_STORE_CASH + 1, DIALOG_STYLE_LIST, "Menu loja", "Anúncios de cash\nAnunciar venda de cash\nRemover meus anúncios", "Selecionar", "Cancelar");
	}
	return 1;
}

stock showPlayerStoreAnnounce(playerid) {

	ShowPlayerDialog(playerid, DIALOG_STORE_CASH + 3, DIALOG_STYLE_INPUT, "Anunciar item", "Digite abaixo a quantidade de cash que deseja vender", "Continuar", "Voltar");
	return true;
}

stock listPlayerStore(playerid, type = STORE_TYPE_CASH) {

	MEGAString[0] = EOS;
	
	new string[95];
	
	new selectedstore;
	
	strcat(MEGAString, "Vendedor\tCash\tPreço\n");
	
	foreach(new index : storeIter) {

		if (StoreInfo[index][storeType] != type)
		    continue;

		format(string, sizeof string, "{7D8084}%s\t{00FF00}€{FFFFFF}%s\t{00AA00}$%s\n",
		StoreInfo[index][storeSeller], FormatGrana(StoreInfo[index][storeCash]), FormatGrana(StoreInfo[index][storePrice]));
		strcat(MEGAString, string);
		
		playerSelectedStore[playerid][selectedstore] = index;
		selectedstore++;
	}
	ShowPlayerDialog(playerid, DIALOG_STORE_CASH, DIALOG_STYLE_TABLIST_HEADERS, "Anúncios", MEGAString, "Comprar", "Voltar");
	return 1;
}

stock listPlayerStoreRemove(playerid, type = STORE_TYPE_CASH) {

	MEGAString[0] = EOS;

	new string[95];

	new selectedstore;

	strcat(MEGAString, "Vendedor\tCash\tPreço\n");

	foreach(new index : storeIter) {

		if (StoreInfo[index][storeType] != type)
		    continue;

		format(string, sizeof string, "{7D8084}%s\t{00FF00}€{FFFFFF}%s\t{00AA00}$%s\n",
		StoreInfo[index][storeSeller], FormatGrana(StoreInfo[index][storeCash]), FormatGrana(StoreInfo[index][storePrice]));
		strcat(MEGAString, string);

		playerSelectedStore[playerid][selectedstore] = index;
		selectedstore++;
	}
	ShowPlayerDialog(playerid, DIALOG_STORE_CASH + 6, DIALOG_STYLE_TABLIST_HEADERS, "Anúncios", MEGAString, "Remover", "Voltar");
	return 1;
}
