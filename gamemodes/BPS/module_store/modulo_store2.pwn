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

\**--------------------------------------------------------------------------**/

#define MAX_STORE_ANNOUNCE_1   		(20)
#define MAX_STORE_ANNOUNCE_2   		(40)
#define MAX_STORE_ANNOUNCE   		(60)



#define DIALOG_STORE_CASH    		(5484)
#define FILE_STORE_CASH      		("ArquivosBPS/store.ini")
#define STORE_TYPE_CASH      		1

enum storeEnum
{
	storeType,
	storeSeller[MAX_PLAYER_NAME],
	
	storeInfoType,
	storeModel,
	storeQuantidade,
	storeCor1,
	storeCor2,
	storeNome[28],
	
	storePriceType,
	storePrice,
	
	storeData,
}
stock StoreInfo[MAX_STORE_ANNOUNCE][storeEnum];

stock Iterator:storeIter<MAX_STORE_ANNOUNCE>;

stock playerSelectedStore[MAX_PLAYERS][MAX_STORE_ANNOUNCE];

stock setStoreCash(quantidade, price, sender[], typePrice)
{
	new index = Iter_Free(storeIter);
	
	if (index != -1)
	{
	    Iter_Add(storeIter, index);
	
	    StoreInfo[index][storeType]  		= STORE_TYPE_CASH;

	    StoreInfo[index][storeQuantidade]  	= quantidade;
			    
	    StoreInfo[index][storeTypePrice] 	= typePrice;
	    StoreInfo[index][storePrice] 		= price;
	    
	    StoreInfo[index][storeData] 		= getdate() + 3;

	    format(StoreInfo[index][storeSeller], MAX_PLAYER_NAME, sender);
	
	    saveStore();
	
	    return true;
	}
	return false;
}

stock setStoreItem(itemtype, itemmodel, quantidade, cor1, cor2, price, sender[], itemnome[], typePrice)
{
	new index = Iter_Free(storeIter);

	if (index != -1)
	{
	    Iter_Add(storeIter, index);

	    StoreInfo[index][storeType]  		= STORE_TYPE_CASH;

        StoreInfo[index][storeInfoType]  	= itemtype;
        StoreInfo[index][storeModel] 	 	= itemmodel;
        StoreInfo[index][storeCor1]  		= cor1;
        StoreInfo[index][storeCor2]  		= cor2;
	    StoreInfo[index][storeQuantidade]  	= quantidade;

	    StoreInfo[index][storeTypePrice] 	= typePrice;
	    StoreInfo[index][storePrice] 		= price;
	    
	    StoreInfo[index][storeData] 		= getdate() + 3;

        format(StoreInfo[index][storeNome], 28, itemnome);

	    format(StoreInfo[index][storeSeller], MAX_PLAYER_NAME, sender);

	    saveStore();

	    return true;
	}
	return false;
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

	for(new index; index < MAX_STORE_ANNOUNCE; index++)
	{
		if (!Iter_Contains(storeIter, index)) continue;

	    if (!strcmp(PlayerName[playerid], StoreInfo[index][storeSeller]))
		{
	        PlayerInfo[playerid][pCashVip] += StoreInfo[index][storeCash];
	        
	        Iter_Remove(storeIter, index);
	        
			format(string, sizeof string, "Tia do Cash: %s removeu seu anuncio de %d cash por $%s", PlayerName[playerid], StoreInfo[index][storeCash], FormatGrana(StoreInfo[index][storePrice]));
			server_log("store", string);
	        
	        playerRemoved = 1;
	        
			foreach(new x : Player)
			{
			    if (GetPVarInt(x, "playerStoreSelected") == index)
				{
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
	}
	else SendClientMessage(playerid, COLOR_GREY, " Você não possui anúncio para remover.");
}

stock saveStore()
{
	new string[128];
	new File:fileStore;
	
	fileStore = fopen(FILE_STORE_CASH, io_write);
	
	if (fileStore)
	{
		for(new index; index < MAX_STORE_ANNOUNCE; index++)
		{
			format(string, sizeof string, "%d|%s|%d|%d|%d|%d|%d|%d|%s|%d|%d|%d\r\n", Iter_Contains(storeIter, index), StoreInfo[index][storeSeller], StoreInfo[index][storeType], StoreInfo[index][storeInfoType], StoreInfo[index][storeModel],
			StoreInfo[index][storeQuantidade], StoreInfo[index][storeCor1], StoreInfo[index][storeCor2], StoreInfo[index][storeNome], StoreInfo[index][storePriceType], StoreInfo[index][storePrice], StoreInfo[index][storeData]);
			fwrite(fileStore, string);
		}
		fclose(fileStore);
	}
}

stock loadStore()
{
	new string[5][24];
	new readString[75];
	new File:fileStore;

	fileStore = fopen(FILE_STORE_CASH, io_read);

	Iter_Clear(storeIter);

	if (fileStore)
	{
		for(new index; index < MAX_STORE_ANNOUNCE; index++)
		{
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

stock listPlayerStore(playerid, pagina)
{
	MEGAString[0] = EOS;
	
	new string[95];
	
	new selectedstore;
	
	strcat(MEGAString, "Data e Hora\tVendedor\tItem/quantidade\tPreço (cash/ouros)\n");
	
	switch (pagina)
	{
	    case 0:
	    {
			for(new index; index < MAX_STORE_ANNOUNCE_1; index++)
			{
				format(string, sizeof string, "{9C9C9C}%s\t{FFFFFF}%s (%d)\t%s\t%s\n", StoreInfo[index][storeDate], StoreInfo[index][storeSeller],
				StoreInfo[index][storeNome], StoreInfo[index][storeQuantidade], StoreInfo[index][storePrice]);
				strcat(MEGAString, string);

				playerSelectedStore[playerid][selectedstore] = index;
				selectedstore++;
			}
		}
		case 1:
	    {
			for(new index = MAX_STORE_ANNOUNCE_1; index < MAX_STORE_ANNOUNCE_2; index++)
			{
				format(string, sizeof string, "{9C9C9C}%s\t{FFFFFF}%s (%d)\t%s\t%s\n", StoreInfo[index][storeDate], StoreInfo[index][storeSeller],
				StoreInfo[index][storeNome], StoreInfo[index][storeQuantidade], StoreInfo[index][storePrice]);
				strcat(MEGAString, string);

				playerSelectedStore[playerid][selectedstore] = index;
				selectedstore++;
			}
		}
		case 2:
	    {
			for(new index = MAX_STORE_ANNOUNCE_2; index < MAX_STORE_ANNOUNCE; index++)
			{
				format(string, sizeof string, "{9C9C9C}%s\t{FFFFFF}%s (%d)\t%s\t%s\n", StoreInfo[index][storeDate], StoreInfo[index][storeSeller],
				StoreInfo[index][storeNome], StoreInfo[index][storeQuantidade], StoreInfo[index][storePrice]);
				strcat(MEGAString, string);

				playerSelectedStore[playerid][selectedstore] = index;
				selectedstore++;
			}
		}
	}
	
	strcat(MEGAString, "{00FF00}(>>) Próxima página de anúncios");
	
	format(string, sizeof string, "{FFFFFF}Marketplace | Página ({00FF00}%d{FFFFFF})", (pagina + 1));

	ShowPlayerDialog(playerid, DIALOG_STORE_CASH, DIALOG_STYLE_TABLIST_HEADERS, string, MEGAString, "Informacoes", "Retornar");
	
	return 1;
}

stock listPlayerStoreRemove(playerid, type = STORE_TYPE_CASH)
{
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
