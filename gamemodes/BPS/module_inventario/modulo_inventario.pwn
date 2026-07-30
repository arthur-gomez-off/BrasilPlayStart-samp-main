/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Inventário
						 ==========================

\**--------------------------------------------------------------------------**/

// ----------------------------------- MÓDULOS INTERLIGADOS --------------------------------------

#include 			"BPS/module_inventario/textdraws.inc" 		//	TextDraws

// ----------------------------------- NOMES SERVER ----------------------------------------------

#define IsPlayerInInventory(%0) 	PlayerInInventory[%0]
#define FileInventory               "ArquivosBPS/Inventory/%s.ini"

#define MAX_ITENS_INVENTARIO        (75)
#define MAX_DROP_ITENS              (800)
#define MAX_PAGES_INVENTORY         (MAX_ITENS_INVENTARIO-15)/15
#define MAX_ITENS_TYPES_LIMIT       (100)

// ----------------------------------- ITENS CONSUMÍVEIS ----------------------------------------------

#define         ITEM_MODEL_RESPAWNORG		1083
#define         ITEM_MODEL_PROCURADO	    1247
#define         ITEM_MODEL_REPARARVEH       954
#define         ITEM_MODEL_IRPARAHQ         1318
#define         ITEM_MODEL_NAMEVEH          953
#define         ITEM_MODEL_REFINADORA       18876
#define         ITEM_MODEL_PALETA			18841
#define         ITEM_PONTOS_ADVOGADO		1923

// ---------------------------------------------------------------------------------------------------

enum
{
									// ITEM TYPE        ITEM MODEL      QUANTIDADE      ITEM NOME               	ITEM COR/FUNÇÃO             ITEM COR2/FUNÇÃO2
	ITEM_TYPE_NONE,                 // 0		        0               0               N/A                         N/A                         N/A
	ITEM_TYPE_WEAPON,               // 1                modelid         munição	       (nome da arma)
	ITEM_TYPE_MACONHA,              // 2                2891	        gramas			Maconha
	ITEM_TYPE_COCAINA,              // 3                2891	        gramas			Cocaina
	ITEM_TYPE_CRACK,                // 4                2891	        gramas			Crack
	ITEM_TYPE_EXPLOSIVO,            // 5                1654	        quantidade	    Explosivo
	ITEM_TYPE_REMEDIO,              // 6                11738	        quantidade	    Remedio Grande
	ITEM_TYPE_REMEDIOP,             // 7                11736	        quantidade	    Remedio Pequeno
	ITEM_TYPE_GASOLINA,             // 8                1650            litros          Galao de Gasolina
	ITEM_TYPE_RADIO,                // 9                2226            quantidade      JBL
	ITEM_TYPE_DINHEIRO,             // 10               1212            quantidade      Dinheiro
	ITEM_TYPE_RESPEITO,             // 11               19941           quantidade      Respeito
	ITEM_TYPE_CONTRATO,             // 12               2894            quantidade      Contrato Hospitalar
	ITEM_TYPE_SKATE,                // 13               19878           quantidade      Skate
	ITEM_TYPE_COMIDA,               // 14               modelid         quantidade      (nome da comida)
	ITEM_TYPE_CELULAR,              // 15               19835         	quantidade      Coca-Cola
	ITEM_TYPE_MINA,                 // 16               19602         	quantidade      Mina Terrestre
	ITEM_TYPE_CAIXAPEQUENA,         // 17               19054         	quantidade      Caixa Surpresa Pequena
	ITEM_TYPE_CAIXAMEDIA,           // 18               19055         	quantidade      Caixa Surpresa Media
	ITEM_TYPE_CAIXAGRANDE,          // 19               19056         	quantidade      Caixa Surpresa Grande
	ITEM_TYPE_CAIXAGIGANTE,         // 20               19058         	quantidade      Caixa Surpresa Gigante
	ITEM_TYPE_MOTORISTA,            // 21               1581         	quantidade      Carteira de Motorista
	ITEM_TYPE_PILOTO,               // 21               1581         	quantidade      Licenca de Piloto
	ITEM_TYPE_MARUJO,               // 21               1581         	quantidade      Licenca Nautica
	ITEM_TYPE_NICK,					// 24               19792         	quantidade      Troca de Nick
	ITEM_TYPE_BONE, 				// 25               modelid        	quantidade      (nome do acessório)
	ITEM_TYPE_BANDANA, 				// 26               modelid        	quantidade      (nome do acessório)
	ITEM_TYPE_OCULOS,				// 27               modelid        	quantidade      (nome do acessório)
	ITEM_TYPE_RELOGIO,				// 28               modelid        	quantidade      (nome do acessório)
	ITEM_TYPE_JETPACK,              // 29               370             quantidade      JetPack
	ITEM_TYPE_MEDKIT,               // 30               11736           quantidade      MedKit de chao
	ITEM_TYPE_HAMBURGER,            // 31               2880            quantidade      Hamburger
	ITEM_TYPE_FATIAPIZZA,           // 32               2881            quantidade      Fatia de Pizza
	ITEM_TYPE_BEBIDA,               // 33               modelid         quantidade      (nome da bebida)
	ITEM_TYPE_TRONCO,               // 34               modelid         quantidade      (nome do acessório)
	ITEM_TYPE_BAU,                  // 35               modelid         quantidade      (nome do báu)
	ITEM_TYPE_CAIXAGOLD,            // 36               19057           quantidade      Caixa Surpresa Gold
	ITEM_TYPE_SKIN,                 // 37               modelid         quantidade      Skin modelid
	ITEM_TYPE_PORTAO, 				// 38               980				quantidade      Portao
	ITEM_TYPE_GUNBOXP,              // 39               3013	        quantidade      Caixa de equipamentos P
	ITEM_TYPE_GUNBOXM,              // 40               2358	        quantidade      Caixa de equipamentos M
	ITEM_TYPE_GUNBOXG,              // 41               3014			quantidade      Caixa de equipamentos G
	ITEM_TYPE_CHAVEFENDA,           // 42               18644			quantidade      Chave de Fenda
	ITEM_TYPE_CHAVEBIELA,           // 43               18633           quantidade      Chave Biela
	ITEM_TYPE_CHAVEFIXA,            // 44               19627           quantidade      Chave Fixa
	ITEM_TYPE_NOTEBOOK,             // 45               19893           quantidade      Notebook
	ITEM_TYPE_CAPACETE,             // 46               modelid         quantidade      Capacete
	ITEM_TYPE_CAIXAPLATINA,         // 47               19918           quantidade      Caixa Surpresa Supreme
	ITEM_TYPE_GARRAFA,              // 48               1668            quantidade      Garrafa d'agua
	ITEM_TYPE_DRONE, 				// 49 				modelid 		quantidade      (nome do veículo)
	ITEM_TYPE_AMOR, 				// 50 				1240 			quantidade      Caixa Surpresa Love
	ITEM_TYPE_COLETE, 				// 51
	ITEM_TYPE_REPAIR, 				// 52
	ITEM_TYPE_KID, 					// 53
	ITEM_TYPE_HALLOWEEN, 			// 54
	ITEM_TYPE_NATAL, 				// 55 				19057 			quantidade		Caixa Surpresa Natal
	ITEM_TYPE_REVEILLON, //56 /setariteminv 56 19057 1 Caixa_Surpresa_Reveillon
	ITEM_TYPE_ORGMES, //57
	ITEM_TYPE_CARNAVAL, //58 /setariteminv 55 19918 1 Caixa_Surpresa_Carnaval
	ITEM_TYPE_3ANOSBPS, //59 /setariteminv 59 19918 1 Caixa_Surpresa_BPS
	ITEM_TYPE_KITUFC, //60
	ITEM_TYPE_KITCOP, //61
	ITEM_TYPE_KITSEXY, //62
	ITEM_TYPE_GRANA, //63
	ITEM_TYPE_COMIDACRU,
	ITEM_TYPE_LIXO,
	ITEM_TYPE_PASCOA, //66
	ITEM_TYPE_MELHORIA,
	ITEM_TYPE_ARRAIA, //68 /setariteminv 68 1240 1 ARRAIA
	ITEM_TYPE_PAPAI,
	ITEM_TYPE_CAIXAULTIMATE,
	ITEM_TYPE_SACOLATHEUS,
	ITEM_TYPE_PAO,
	ITEM_TYPE_CONSUMIVEL, 			// 73				18841			quantidade		Paleta (Arco-Iris)
	ITEM_TYPE_CARNAVALP,
	ITEM_TYPE_BPSPRO,
	ITEM_TYPE_PASCOAP,
	ITEM_TYPE_MOTHER,
	ITEM_TYPE_MOTHERP,
	ITEM_TYPE_SEMENTE,
	ITEM_TYPE_REGADOR,
	ITEM_TYPE_SEMIPRONTA,
	ITEM_TYPE_LOVEP,
	ITEM_TYPE_COPA,
	ITEM_TYPE_COPAP,
	ITEM_TYPE_SACOLATHEUS_PLUS, //85
	ITEM_TYPE_ULTIMATE, 			//		86 2663 1 Sacola Ultimate
	ITEM_TYPE_HALLOWEEN_PLUS,         // 87 6865 1 Caixa Halloween Pro
	ITEM_TYPE_NATAL_PLUS,            // 88
	ITEM_TYPE_REVEILLON_PRO,         // 89
	ITEM_TYPE_ORGAO,
	ITEM_TYPE_SACOLAPREVISOES,          // 91
	ITEM_TYPE_SACOLAFERIAS,
	ITEM_TYPE_MOCHILAPREMIADA           // 93
}

enum InventoryEnum
{
	item_valid,
	item_type,
	item_model,
	item_vender,
	item_nome[30],
	item_quantia,
	item_cor1,
	item_cor2,
}

enum InventoryDropEnum
{
	drop_valid,
	drop_type,
	drop_model,
	drop_quantia,
	drop_nome[30],
	drop_world,
	drop_house,
	drop_time,
	Float:drop_x,
	Float:drop_y,
	Float:drop_z,
	Text3D:drop_text,
	drop_object,
	drop_cor1,
	drop_cor2,
}

new Iterator:playerItemType[MAX_ITENS_TYPES_LIMIT]<MAX_ITENS_INVENTARIO>;
new itensPlayer[MAX_ITENS_INVENTARIO][InventoryEnum];
new InventarioInfo[MAX_PLAYERS]		[MAX_ITENS_INVENTARIO][InventoryEnum];
new DropItensInfo                   [MAX_DROP_ITENS][InventoryDropEnum];
new ItemSelected                    [MAX_PLAYERS];
new PageInventory                   [MAX_PLAYERS];
new bool:PlayerInInventory          [MAX_PLAYERS];

// 	Funções
new ObjectsArmas[47] =
{
	331,331,333,334,335,336,337,338,339,341,321,322,323,324,325,326,342,343,344, 999,999,999,346,347,348,349,350,351,352,353,355,356,372,357,358,359,360,361,362, 363,364,365,366,367,368,368,371
};

serverCallback:resetInventory(playerid)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
	    if (inv < 15) textQuantia[inv][playerid] = PlayerText:-1;
	    InventarioInfo[playerid][inv][item_valid] 	= 0;
	    InventarioInfo[playerid][inv][item_type] 	= ITEM_TYPE_NONE;
	    InventarioInfo[playerid][inv][item_model] 	= 0;
	    InventarioInfo[playerid][inv][item_quantia] = 0;
	    InventarioInfo[playerid][inv][item_vender]  = 0;
	    InventarioInfo[playerid][inv][item_cor1] 	= 0;
	    InventarioInfo[playerid][inv][item_cor2] 	= 0;
	    format(InventarioInfo[playerid][inv][item_nome], 75, "Nenhum Item");
	}
}

serverCallback:resetItem(playerid, itemid)
{
	if (itemid < 0 || itemid >= MAX_ITENS_INVENTARIO) return false;

	InventarioInfo[playerid][itemid][item_valid] 	= 0;
 	InventarioInfo[playerid][itemid][item_type] 	= ITEM_TYPE_NONE;
  	InventarioInfo[playerid][itemid][item_model] 	= 0;
   	InventarioInfo[playerid][itemid][item_quantia]  = 0;
   	InventarioInfo[playerid][itemid][item_vender]   = 0;
   	InventarioInfo[playerid][itemid][item_cor1] 	= 0;
	InventarioInfo[playerid][itemid][item_cor2] 	= 0;
   	format(InventarioInfo[playerid][itemid][item_nome], 75, "Nenhum Item");

   	return true;
}

serverCallback:isInventoryFull(playerid)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (!InventarioInfo[playerid][inv][item_valid]) return false;
	}
	return true;
}

serverCallback:countItensInventory(playerid)
{
	new count;

	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid]) count++;
	}
	return count;
}

stock GetPlayerFreeSlots(playerid)
{
	return (MAX_ITENS_INVENTARIO - countItensInventory(playerid));
}

stock givePlayerItem(playerid, itemtype, modelid, quantidade, itemnome[], cor1 = 0, cor2 = 0)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (!InventarioInfo[playerid][inv][item_valid])
		{
		    InventarioInfo[playerid][inv][item_valid] 	= 1;
		    InventarioInfo[playerid][inv][item_type] 	= itemtype;
		    InventarioInfo[playerid][inv][item_model] 	= modelid;
		    InventarioInfo[playerid][inv][item_quantia] = quantidade;
		    format(InventarioInfo[playerid][inv][item_nome], 75, itemnome);
		    InventarioInfo[playerid][inv][item_cor1] 	= cor1;
		    InventarioInfo[playerid][inv][item_cor2] 	= cor2;

		    if (IsPlayerInInventory(playerid) && !IsPlayerInAndroid(playerid)) updateSlotInventory(playerid, inv);
		    
		    return true;
		}
	}
	return false;
}

serverCallback: organizarInvTimer(playerid, Float:percent)
{
	if (percent >= 100.0)
	{
        percent = 100.0;

        HidePlayerProgressBar(playerid, BarOrganizarInv[playerid]);

        organizarPlayerInventory(playerid);

        SetPVarInt(playerid, "timerOrganizarInv", -1);
    }
	else
	{
        percent += 1.0;
        SetPVarInt(playerid, "timerOrganizarInv", SetTimerEx("organizarInvTimer", 25, false, "if", playerid, percent));

		SetPlayerProgressBarValue(playerid, BarOrganizarInv[playerid], percent);
	}
	return true;
}

stock organizarPlayerInventory(playerid)
{
	if (gettime() < GetPVarInt(playerid, "organizarInv"))
	{
	    ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, " ", "{DB2121}Você organizou seu inventário á poucos segundos.", "Fechar", "");
	    return true;
	}

	// Loop nos itens
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_vender])
			return ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, " ", "{DB2121}Você não pode organizar o inventário durante uma negociação.", "Fechar", "");
	}

	// Clear itter
	for(new types; types < MAX_ITENS_TYPES_LIMIT; types++)
	{
		Iter_Clear(playerItemType[types]);
	}

	// Loop nos itens
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
	    itensPlayer[inv][item_valid] 	= InventarioInfo[playerid][inv][item_valid];
	    itensPlayer[inv][item_type] 	= InventarioInfo[playerid][inv][item_type];
	    itensPlayer[inv][item_model] 	= InventarioInfo[playerid][inv][item_model];
	    itensPlayer[inv][item_quantia]  = InventarioInfo[playerid][inv][item_quantia];
	    format(itensPlayer[inv][item_nome], 75, InventarioInfo[playerid][inv][item_nome]);
	    itensPlayer[inv][item_cor1] 	= InventarioInfo[playerid][inv][item_cor1];
	    itensPlayer[inv][item_cor2] 	= InventarioInfo[playerid][inv][item_cor2];

	    // Resetar item
	    InventarioInfo[playerid][inv][item_valid] 	= 0;
	    InventarioInfo[playerid][inv][item_type] 	= ITEM_TYPE_NONE;
	    InventarioInfo[playerid][inv][item_model] 	= 0;
	    InventarioInfo[playerid][inv][item_quantia] = 0;
	    InventarioInfo[playerid][inv][item_vender]  = 0;
	    format(InventarioInfo[playerid][inv][item_nome], 75, "Nenhum Item");
	    InventarioInfo[playerid][inv][item_cor1] 	= 0;
	    InventarioInfo[playerid][inv][item_cor2] 	= 0;

	    // Add tipo
	    Iter_Add(playerItemType[itensPlayer[inv][item_type]], inv);
	}

	// Dar todos os itens novamente(Ordem definida pelo ID do tipo)
	for(new types; types < MAX_ITENS_TYPES_LIMIT; types++)
	{
		foreach(new inv : playerItemType[types])
		{
			if (itensPlayer[inv][item_valid])
			{
				givePlayerItem(playerid, itensPlayer[inv][item_type], itensPlayer[inv][item_model], itensPlayer[inv][item_quantia], itensPlayer[inv][item_nome], itensPlayer[inv][item_cor1], itensPlayer[inv][item_cor2]);
	        }
	    }
	}

	// Atualizar inventário
	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, " ", "{325FE5}Você organizou o inventário com sucesso!", "Fechar", "");

    destroyOpcoes(playerid);

    ItemSelected[playerid] = -1;

    SetPVarInt(playerid, "organizarInv", gettime() + 5);

	PlayerInInventory[playerid] = true;
	SetPVarInt(playerid, "Combinando", 0);
	SetPVarInt(playerid, "Movendo", 0);
	SetPVarInt(playerid, "boneItem", -1);

	for(new text; text != sizeof textInventory; text++)
	    PlayerTextDrawShow(playerid, textInventory[text][playerid]);

    updateItensInventory(playerid);

	SelectTextDraw(playerid, 0xFFFFFFFF);

	updateInventoryText(playerid);

	return true;
}

stock getPlayerItemInfo(playerid, itemid, &valid, &type, &modelid, &quantidade, itemnome[])
{
	if (!InventarioInfo[playerid][itemid][item_valid]) return false;
	
	valid 		= InventarioInfo[playerid][itemid][item_valid];
  	type 		= InventarioInfo[playerid][itemid][item_type];
	modelid 	= InventarioInfo[playerid][itemid][item_model];
	quantidade 	= InventarioInfo[playerid][itemid][item_quantia];
	format(itemnome, 75, InventarioInfo[playerid][itemid][item_nome]);

	return true;
}

CMD:criaritem(playerid, params[])
{
	if (strcmp(PlayerName[playerid], "ZeebooL_Shox", true) && strcmp(PlayerName[playerid], "Pedro_KilleR", true) && strcmp(PlayerName[playerid], "iHollyZinhO", true) && strcmp(PlayerName[playerid], "iYsaaC_OldRSF", true))
	    return SendClientMessage(playerid, -1, "Seu nick não tem permissão para usar o comando.");
	    
	if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você precisa estar de fundador para usar esse comando.");

	new string[154];

	new itemtype, modelid, quantidade, itemnome[25], cor1, cor2;

	if (sscanf(params, "ddddds[25]", itemtype, modelid, quantidade, cor1, cor2, itemnome)) return SendClientMessage(playerid, -1, "Modo de uso: /criaritem (type) (model) (quantidade) (cor1) (cor2) (itemnome)");

	format(string, sizeof string, "AdmAviso: %s criou item (type: %d, model: %d, quant: %d, cor1: %d, cor2: %d, %s.", PlayerName[playerid], itemtype, modelid, quantidade, cor1, cor2, itemnome);
	AdminChatToAll(COLOR_LIGHTRED, string, 1);
	
	format(string, sizeof string, "[C-ITEM]: %s | type %d | model %d | quantidade %d | cor1: %d | cor 2: %d | nome %s", PlayerName[playerid], itemtype, modelid, quantidade, cor1, cor2, itemnome);
	SendClientMessage(playerid, COLOR_LIGHTBLUE, string), server_log("inventarioitem", string);
		
	givePlayerItem(playerid, itemtype, modelid, quantidade, itemnome, cor1, cor2);
	
	return true;
}

stock createDroppedItem(Float:x, Float:y, Float:z, itemnome[], type, model, quantia, world = 0, house = 0, cor1 = 0, cor2 = 0)
{
	if (quantia < 1 || type == ITEM_TYPE_NONE) return false;

	for(new drop; drop != MAX_DROP_ITENS; drop++)
	{
	    if (!DropItensInfo[drop][drop_valid])
		{
	        new drop_string[128];

	        DropItensInfo[drop][drop_valid] = 1;

	        DropItensInfo[drop][drop_x] = x;
	        DropItensInfo[drop][drop_y] = y;
	        DropItensInfo[drop][drop_z] = z;

	        DropItensInfo[drop][drop_type] = type;
	        DropItensInfo[drop][drop_model] = model;
	        DropItensInfo[drop][drop_quantia] = quantia;
	        DropItensInfo[drop][drop_world] = world;
	        DropItensInfo[drop][drop_house] = house;
	        
	        DropItensInfo[drop][drop_cor1] = cor1;
	        DropItensInfo[drop][drop_cor2] = cor2;

	        format(DropItensInfo[drop][drop_nome], 75, itemnome);
	        
	        switch (type)
	        {
				case ITEM_TYPE_WEAPON:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(ObjectsArmas[model], DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 93.7, 120.0, random(360), world);

					format(drop_string, sizeof (drop_string), "Item: %s\nBala(s): %d", itemnome, quantia);
				}
				case ITEM_TYPE_EXPLOSIVO:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], -90.0, 0.0, random(360), world);

					format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
				}
				case ITEM_TYPE_REMEDIO:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), world);

					format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
				}
				case ITEM_TYPE_GASOLINA:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], -90.0, 0.0, random(360), world);

					format(drop_string, sizeof (drop_string), "Item: %s\nLitro(s) %d", itemnome, quantia);
				}
				case ITEM_TYPE_SKATE, ITEM_TYPE_COMIDA, ITEM_TYPE_CELULAR:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), world);

					format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
				}
				case ITEM_TYPE_DRONE:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(2485, DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), -1, -1, -1, 80.0);
                	format(drop_string, sizeof (drop_string), "%s", itemnome);
				}
				case ITEM_TYPE_SKIN:
				{
					DropItensInfo[drop][drop_object] = CreateDynamicObject(2846, DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), -1, -1, -1, 80.0);
               		format(drop_string, sizeof (drop_string), "%s", itemnome);
				}
				default:
				{
                    DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), world);

			    	format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			    }
			}
			DropItensInfo[drop][drop_text] = CreateDynamic3DTextLabel(drop_string, 0xFFFFFF50,
			DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, world);

			return true;
	    }
	}
	return false;
}

serverCallback: saveInventory(playerid)
{
    new fileName[144];

    format(fileName, sizeof (fileName), FileInventory, PlayerName[playerid]);

    new string_inv[144];

    new File: fileInventory = fopen(fileName, io_write);

    if (fileInventory)
    {
        for(new inv; inv < MAX_ITENS_INVENTARIO; inv++)
        {
            format(string_inv, sizeof (string_inv), "%s|%d|%d|%d|%d|%d|%d\n",
                InventarioInfo[playerid][inv][item_nome],
                InventarioInfo[playerid][inv][item_valid],
                InventarioInfo[playerid][inv][item_type],
                InventarioInfo[playerid][inv][item_model],
                InventarioInfo[playerid][inv][item_quantia],
				InventarioInfo[playerid][inv][item_cor1],
				InventarioInfo[playerid][inv][item_cor2]);

            // write
            fwrite(fileInventory, string_inv);
        }
        fclose(fileInventory);
    }
    return 1;
}

serverCallback: loadInventory(playerid)
{
	new fileName[128];

	format(fileName, sizeof (fileName), FileInventory, PlayerName[playerid]);

	new string_read[128];
	new string_inv[8][76];

	new File: fileInventory = fopen(fileName, io_read);

	if (fileInventory)
	{
		for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
		{
			fread(fileInventory, string_read);
			splitInventory(string_read, string_inv, '|');

			format(InventarioInfo[playerid][inv][item_nome], 75, string_inv[0]);
		    InventarioInfo[playerid][inv][item_valid] 	= strval(string_inv[1]);
		    InventarioInfo[playerid][inv][item_type] 	= strval(string_inv[2]);
		    InventarioInfo[playerid][inv][item_model] 	= strval(string_inv[3]);
		    InventarioInfo[playerid][inv][item_quantia] = strval(string_inv[4]);
		    InventarioInfo[playerid][inv][item_cor1] = strval(string_inv[5]);
		    InventarioInfo[playerid][inv][item_cor2] = strval(string_inv[6]);

		    if (strlen(InventarioInfo[playerid][inv][item_nome]) < 3) {
		        resetItem(playerid, inv);
		    }
		}

	    fclose(fileInventory);
	}
	return 1;
}

serverCallback: showInventory_Android(playerid)
{
	if (IsPlayerInInventory(playerid) || GetPVarInt(playerid, "p_intrade") || GetPlayerAnimationIndex(playerid) == 1130) return false;

	if ((GetPlayerAnimationIndex(playerid) >= 958 && GetPlayerAnimationIndex(playerid) <= 978) || GetPlayerAnimationIndex(playerid) == 1134) return false;

	if (GetPVarInt(playerid, "Abordado")) return SendClientMessage(playerid, -1, "Você não pode usar esse comando em uma abordagem."), false;

	if (pegandoFogo[playerid]) return SendClientMessage(playerid, -1, "Você não pode usar o inventário agora pois tomou dano de fogo recentemente."), false;

	if (PlayerInfo[playerid][pJailed] || PlayerInfo[playerid][pHospital] || pmorto[playerid] ||
		GetPVarInt(playerid, "ExplodindoPorta") || (PlayerInEvento(playerid) && PlayerInfo[playerid][pAdmin] < 1))
	    return SendClientMessage(playerid, COLOR_LIGHTRED, " Você não pode abrir o inventário agora !");

	if (IsPlayerInDrone(playerid)) return false;

	if (!IsPlayerInAnyVehicle(playerid) && GetPlayerSpecialAction(playerid) != 2)
	{
		SetPlayerAttachedObject(playerid, Slot_Mochila, 19559,6,-0.018999,0.224000,-0.078999,60.800003,15.400002,66.199981);
		ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0);
	}

    Audio_Play(playerid, 45);

    ItemSelected[playerid] = -1;

	PlayerInInventory[playerid] = true;
	SetPVarInt(playerid, "Combinando",  0);
	SetPVarInt(playerid, "Movendo",  0);
	SetPVarInt(playerid, "boneItem", -1);
	
	updateInventory_Android(playerid);

	return 1;
}

updateInventory_Android(playerid)
{
    MEGAString[0] = EOS;

	strcat(MEGAString, "Slot\tNome do item\tQuantidade\n");

    new inv_string[200];

	for(new inv = PageInventory[playerid] * 15; inv < (PageInventory[playerid] + 1) * 15; inv++)
	{
	    format(inv_string, sizeof inv_string, "{9C9C9C}%d\t{FFFFFF}%s\t%d\n", inv, InventarioInfo[playerid][inv][item_nome], InventarioInfo[playerid][inv][item_quantia]);
   		strcat(MEGAString, inv_string);
	}
	
	strcat(MEGAString, "{9C9C9C}-\tPágina anterior\t{FFFFFF}(<<)\n");
	strcat(MEGAString, "{9C9C9C}-\tPróxima página\t{FFFFFF}(>>)");

	format(inv_string, sizeof (inv_string), "%s | ITENS %d/%d | PAGINA %d/%d", PlayerName[playerid], countItensInventory(playerid), MAX_ITENS_INVENTARIO, PageInventory[playerid] + 1, MAX_PAGES_INVENTORY + 1);
	ShowPlayerDialog(playerid, 32, DIALOG_STYLE_TABLIST_HEADERS, inv_string, MEGAString, "Selecionar", "Fechar");
}

serverCallback: showInventory(playerid)
{
	if (IsPlayerInAndroid(playerid)) return showInventory_Android(playerid);

	if (IsPlayerInInventory(playerid) || GetPVarInt(playerid, "p_intrade") || GetPlayerAnimationIndex(playerid) == 1130) return false;
	
	if ((GetPlayerAnimationIndex(playerid) >= 958 && GetPlayerAnimationIndex(playerid) <= 978) || GetPlayerAnimationIndex(playerid) == 1134) return false;
	
	if (GetPVarInt(playerid, "Abordado")) return SendClientMessage(playerid, -1, "Você não pode usar esse comando em uma abordagem."), false;
	
	if (pegandoFogo[playerid]) return SendClientMessage(playerid, -1, "Você não pode usar o inventário agora pois tomou dano de fogo recentemente."), false;

	if (PlayerInfo[playerid][pJailed] || PlayerInfo[playerid][pHospital] || pmorto[playerid] ||
		GetPVarInt(playerid, "ExplodindoPorta") || (PlayerInEvento(playerid) && PlayerInfo[playerid][pAdmin] < 1)) {
		
	    return SendClientMessage(playerid, COLOR_LIGHTRED, " Você não pode abrir o inventário agora !");
	}
	
	if ( IsPlayerInDrone(playerid) ) {
	    return 0;
	}

	if (!IsPlayerInAnyVehicle(playerid) && GetPlayerSpecialAction(playerid) != 2) {
		SetPlayerAttachedObject(playerid, Slot_Mochila, 19559,6,-0.018999,0.224000,-0.078999,60.800003,15.400002,66.199981);
		ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0);
	}

    Audio_Play(playerid, 45);

    destroyOpcoes(playerid);

    ItemSelected[playerid] = -1;

	PlayerInInventory[playerid] = true;
	SetPVarInt(playerid, "Combinando",  0);
	SetPVarInt(playerid, "Movendo",  0);
	SetPVarInt(playerid, "boneItem", -1);

	for(new text; text != sizeof textInventory; text++) {
	    PlayerTextDrawShow(playerid, textInventory[text][playerid]);
	}

    updateItensInventory(playerid);

	SelectTextDraw(playerid, 0x9C9C9C80);

	updateInventoryText(playerid);

	return 1;
}

updateInventoryText(playerid)
{
	new string[89];
	format(string, sizeof string, "Inventario de ~w~%s", PlayerName[playerid]);
	PlayerTextDrawSetString(playerid, textInventory[1][playerid], string);
	
	format(string, sizeof string, "Itens: ~w~%d/%d", countItensInventory(playerid), MAX_ITENS_INVENTARIO);
	PlayerTextDrawSetString(playerid, textInventory[7][playerid], string);
}

stock hideInventory(playerid, cancelselect = 1, cancelanim = 1)
{
	if (!IsPlayerInInventory(playerid)) return false;

	RemovePlayerAttachedObject(playerid, Slot_Mochila);

	destroyOpcoes(playerid);

	if (!IsPlayerInAnyVehicle(playerid) && GetPlayerSpecialAction(playerid) != 2 && cancelanim) {
	    ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 0, 1, 1, 0, 0);
		ClearAnimations(playerid);
	}

    Audio_Play(playerid, 46);

	PlayerInInventory[playerid] = false;

	for(new text; text != sizeof textInventory; text++) {
	    PlayerTextDrawHide(playerid, textInventory[text][playerid]);
	}

	for(new inv; inv != 15; inv++) {
		PlayerTextDrawHide(playerid, textItemPreview[inv][playerid]);
		PlayerTextDrawHide(playerid, textQuantia[inv][playerid]);
	}

	if (cancelselect) CancelSelectTextDraw(playerid);

	return 1;
}
	
serverCallback: updateItensInventory(playerid)
{
	new string_inventory[75];

	for(new inv = PageInventory[playerid] * 15; inv < (PageInventory[playerid] + 1) * 15; inv++)
	{
        new textid = inv - (PageInventory[playerid] * 15);

		if (InventarioInfo[playerid][inv][item_valid]) {

			if (InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_WEAPON) {
                PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
				PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], ObjectsArmas[InventarioInfo[playerid][inv][item_model]]);
			}
			else if (InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_MOTORISTA || InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_PILOTO || InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_MARUJO) {
                PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, 180.000000, 1.000000);
				PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][inv][item_model]);
			}
			else if (InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_EXPLOSIVO) {
                PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, 180.000000, 1.000000);
				PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][inv][item_model]);
			}
			else if (InventarioInfo[playerid][inv][item_type] == ITEM_TYPE_DRONE) {
			    PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][inv][item_model]);
			    PlayerTextDrawSetPreviewVehCol(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][inv][item_cor1], InventarioInfo[playerid][inv][item_cor2]);
			}
			else {
		    	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][inv][item_model]);
			}
		} else {
		    PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], 999);
		}

		if (ItemSelected[playerid] == inv) {
			PlayerTextDrawBackgroundColor(playerid, textItemPreview[textid][playerid], -246);
		} else {
		    PlayerTextDrawBackgroundColor(playerid, textItemPreview[textid][playerid], -236);
		}
		if (IsPlayerInInventory(playerid)) {

			updateSlotQuantia(playerid, inv);

			PlayerTextDrawShow(playerid, textItemPreview[textid][playerid]);
			PlayerTextDrawShow(playerid, textQuantia[textid][playerid]);
		}
	}
	format(string_inventory, sizeof (string_inventory), "Pagina ~w~%d - %d", PageInventory[playerid] + 1, MAX_PAGES_INVENTORY + 1);
	PlayerTextDrawSetString(playerid, textInventory[4][playerid], string_inventory);
}

serverCallback: updateSlotQuantia(playerid, slotid) {

	if (IsPlayerInInventory(playerid)) {

		new string_inventory[55];

		new textid = slotid - (PageInventory[playerid] * 15);

		if (InventarioInfo[playerid][slotid][item_valid]) {
			format(string_inventory, sizeof(string_inventory), "%s   ~b~~h~%d", InventarioInfo[playerid][slotid][item_nome], InventarioInfo[playerid][slotid][item_quantia]);
		} else {
  			format(string_inventory, sizeof(string_inventory), "_");
		}
		PlayerTextDrawSetString(playerid, textQuantia[textid][playerid], string_inventory);
	}
	return 1;
}

serverCallback: updateSlotInventory(playerid, slotid)
{
	if (slotid < 0 || slotid >= MAX_ITENS_INVENTARIO) return false;

    new textid = slotid - (PageInventory[playerid] * 15);

	if (textid < 0 || textid > 14) return false;

	if (InventarioInfo[playerid][slotid][item_valid]) {

		if (InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_WEAPON) {
            PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, -55.000000, 1.000000);
			PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], ObjectsArmas[InventarioInfo[playerid][slotid][item_model]]);
		}
		else if (InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_MOTORISTA || InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_PILOTO || InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_MARUJO) {
            PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, 180.000000, 1.000000);
			PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][slotid][item_model]);
		}
		else if (InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_EXPLOSIVO) {
            PlayerTextDrawSetPreviewRot(playerid, textItemPreview[textid][playerid], -16.000000, 0.000000, 180.000000, 1.000000);
			PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][slotid][item_model]);
		}
		else if (InventarioInfo[playerid][slotid][item_type] == ITEM_TYPE_DRONE) {
		    PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][slotid][item_model]);
		    PlayerTextDrawSetPreviewVehCol(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][slotid][item_cor1], InventarioInfo[playerid][slotid][item_cor2]);
		}
		else {
	    	PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], InventarioInfo[playerid][slotid][item_model]);
		}
	} else {
 		PlayerTextDrawSetPreviewModel(playerid, textItemPreview[textid][playerid], 999);
	}


	if (ItemSelected[playerid] == slotid) {
		PlayerTextDrawBackgroundColor(playerid, textItemPreview[textid][playerid], -246);
	} else {
	    PlayerTextDrawBackgroundColor(playerid, textItemPreview[textid][playerid], -236);
	}

	if (IsPlayerInInventory(playerid)) {
        updateSlotQuantia(playerid, slotid);

		PlayerTextDrawShow(playerid, textItemPreview[textid][playerid]);
		PlayerTextDrawShow(playerid, textQuantia[textid][playerid]);
	}

	return 1;
}

IsItemCombinavel(itemtype)
{
	switch(itemtype)
	{
	    case ITEM_TYPE_WEAPON, ITEM_TYPE_MACONHA, ITEM_TYPE_COCAINA, ITEM_TYPE_CRACK, ITEM_TYPE_DINHEIRO, ITEM_TYPE_GRANA, ITEM_TYPE_RESPEITO, ITEM_TYPE_COMIDACRU,
		ITEM_TYPE_CONTRATO, ITEM_TYPE_CAIXAPEQUENA, ITEM_TYPE_CAIXAMEDIA, ITEM_TYPE_CAIXAGRANDE, ITEM_TYPE_CAIXAGIGANTE: return true;
	}
	return false;
}

IsItemFiftyCombinavel(itemtype)
{
	switch(itemtype)
	{
	    case ITEM_TYPE_REMEDIO, ITEM_TYPE_MEDKIT, ITEM_TYPE_REMEDIOP: return true;
	}
	return false;
}

itemIsNotCombinavel(itemtype)
{
	switch(itemtype)
	{
	    case ITEM_TYPE_LIXO: return true;
	}
	return false;
}

stock isModelRefinavel(itemmodel)
{
    switch(itemmodel)
	{
	    case 2052,2053,2054,19528,18638,18639,18926,18927,18928,18929,18930,18931,18932,18933,18934,18935,18944,18945,18946,18947,18948,18949,18950,18951,18962,18967,18968,18969,18970,18971,
		18972,18973,19064,19065,19066,19067,19068,19069,19093,19094,19095,19096,19097,19098,19137,19160,19161,19162,19330,19331,19352,19487,19488,19520,19521,19314,19317,19318,19319,19559,19078,
		18974,19036,19037,19038,19163,19472,19557,19801,18912,18913,18914,18915,18916,18917,18918,18919,18920,18891,18892,18893,18894,18895,18896,18897,18898,18899, 19013,19014,19015,19016,19017,
		18900,18901,18902,18903,18904,18905,18906,18907,18908,18909,18910,19039,19040,19041,19042,19043,19044,19045,19046,19047,19048,19049,19050,19051,19052,19053,19006,19007,19008,19009,
		19010,19011,19012,19018,19019,19020,19021,19022,19023,19024,19025,19026,19027,19028,19029,19030,19031,19032,19033,19034,19035,19421,19422,19423,19424: return true;
	}
	return false;
}

stock isItemRefinavel(itemtype)
{
	switch(itemtype)
	{
	    case ITEM_TYPE_TRONCO, ITEM_TYPE_BONE, ITEM_TYPE_OCULOS, ITEM_TYPE_BANDANA, ITEM_TYPE_RELOGIO: return true;
	}
	return false;
}

serverCallback: tryCombinar(playerid, item1, item2)
{
	SetPVarInt(playerid, "Combinando", 0);
	SelectTextDraw(playerid, 0x00FFFFFF);

	if (item1 < 0 || item2 < 0 || item1 >= MAX_ITENS_INVENTARIO || item2 >= MAX_ITENS_INVENTARIO)
	{
        Audio_Play(playerid, 51);
		return 0;
	}

	if (InventarioInfo[playerid][item1][item_model] == InventarioInfo[playerid][item2][item_model] && InventarioInfo[playerid][item1][item_type] == InventarioInfo[playerid][item2][item_type] &&
	InventarioInfo[playerid][item1][item_cor1] == InventarioInfo[playerid][item2][item_cor1] && InventarioInfo[playerid][item1][item_cor2] == InventarioInfo[playerid][item2][item_cor2] && item1 != item2)
	{
	    if ((InventarioInfo[playerid][item1][item_quantia] + InventarioInfo[playerid][item2][item_quantia]) > 0 && itemIsNotCombinavel(InventarioInfo[playerid][item2][item_type]))
		{
	        SendClientMessage(playerid, COLOR_LIGHTRED, "O item selecionado não pode ser combinado.");
            Audio_Play(playerid, 51);
		}
	    else if ((InventarioInfo[playerid][item1][item_quantia]+InventarioInfo[playerid][item2][item_quantia]) > 5
			&& !IsItemCombinavel(InventarioInfo[playerid][item2][item_type]) && !IsItemFiftyCombinavel(InventarioInfo[playerid][item2][item_type])) {
			
	        SendClientMessage(playerid, COLOR_LIGHTRED, "O item selecionado suporta apenas 5 unidades.");
            Audio_Play(playerid, 51);
		}
		else if ((InventarioInfo[playerid][item1][item_quantia]+InventarioInfo[playerid][item2][item_quantia]) > 50
			&& !IsItemCombinavel(InventarioInfo[playerid][item2][item_type])) {
				
	        SendClientMessage(playerid, COLOR_LIGHTRED, "O item selecionado suporta apenas 50 unidades.");
            Audio_Play(playerid, 51);
		} else {
			InventarioInfo[playerid][item2][item_quantia] += InventarioInfo[playerid][item1][item_quantia];

			resetItem(playerid, item1);
    	    Audio_Play(playerid, 48);
		}
	}
	else SendClientMessage(playerid, COLOR_LIGHTRED, " * Não foi possível combinar os dois Itens !"), Audio_Play(playerid, 51);

	ItemSelected[playerid] = -1;

	updateSlotInventory(playerid, item1);
	updateSlotInventory(playerid, item2);

	updateInventoryText(playerid);

	return false;
}

serverCallback: moverItem(playerid, item1, item2)
{
	SetPVarInt(playerid, "Movendo", 0);
	SelectTextDraw(playerid, 0x00FFFFFF);

	if (item1 < 0 || item2 < 0 || item1 >= MAX_ITENS_INVENTARIO || item2 >= MAX_ITENS_INVENTARIO) {
        Audio_Play(playerid, 51);
		return 0;
	}

	if (InventarioInfo[playerid][item2][item_type] == ITEM_TYPE_NONE) {

	    InventarioInfo[playerid][item2][item_valid] = InventarioInfo[playerid][item1][item_valid];
	    InventarioInfo[playerid][item2][item_type] = InventarioInfo[playerid][item1][item_type];
	    InventarioInfo[playerid][item2][item_model] = InventarioInfo[playerid][item1][item_model];
	    InventarioInfo[playerid][item2][item_quantia] = InventarioInfo[playerid][item1][item_quantia];
	    format(InventarioInfo[playerid][item2][item_nome], 75, InventarioInfo[playerid][item1][item_nome]);
	    InventarioInfo[playerid][item2][item_cor1] = InventarioInfo[playerid][item1][item_cor1];
	    InventarioInfo[playerid][item2][item_cor2] = InventarioInfo[playerid][item1][item_cor2];

		resetItem(playerid, item1);
  		Audio_Play(playerid, 49);
	} else {
	    SendClientMessage(playerid, COLOR_LIGHTRED, " * Não foi possível mover este item !");
        Audio_Play(playerid, 51);
	}

	ItemSelected[playerid] = -1;

	updateSlotInventory(playerid, item1);
	updateSlotInventory(playerid, item2);

	return 0;
}


stock utilizarItem(playerid, itemid, quant=1)
{
	if (itemid < 0 || itemid >= MAX_ITENS_INVENTARIO) return Audio_Play(playerid, 51), false;

	if (InventarioInfo[playerid][itemid][item_quantia])
	{
		if (!IsItemUtilizavel(playerid, itemid))
			return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não pode utilizar este item !"), Audio_Play(playerid, 51);

		switch (InventarioInfo[playerid][itemid][item_type])
        {
            case ITEM_TYPE_RESPEITO, ITEM_TYPE_CAIXAPEQUENA, ITEM_TYPE_CAIXAMEDIA, ITEM_TYPE_CAIXAGRANDE, ITEM_TYPE_CAIXAGIGANTE:
            {
		        if (OnPlayerUseItem(playerid, itemid, InventarioInfo[playerid][itemid][item_nome], InventarioInfo[playerid][itemid][item_type],
				InventarioInfo[playerid][itemid][item_model], quant, InventarioInfo[playerid][itemid][item_cor1], InventarioInfo[playerid][itemid][item_cor2]))
	            {
					InventarioInfo[playerid][itemid][item_quantia] -= quant;
				}
			}
			default:
			{
				if (OnPlayerUseItem(playerid, itemid, InventarioInfo[playerid][itemid][item_nome], InventarioInfo[playerid][itemid][item_type], InventarioInfo[playerid][itemid][item_model],
				InventarioInfo[playerid][itemid][item_quantia], InventarioInfo[playerid][itemid][item_cor1], InventarioInfo[playerid][itemid][item_cor2]))
				{
					InventarioInfo[playerid][itemid][item_quantia] --;
				}
			}
		}
		Audio_Play(playerid, 52);

		if (InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_WEAPON ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_MACONHA ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_COCAINA ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_CRACK ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_DINHEIRO ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_GRANA ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_GASOLINA ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_COLETE ||
		InventarioInfo[playerid][itemid][item_type] == ITEM_TYPE_SEMIPRONTA)
		{
			InventarioInfo[playerid][itemid][item_quantia] = 0;
		}
	  	if (InventarioInfo[playerid][itemid][item_quantia] <= 0)
		{
			resetItem(playerid, itemid);
			ItemSelected[playerid] = -1;
	 	}
	 	if (!IsPlayerInAndroid(playerid))
	 	{
	   		updateSlotInventory(playerid, itemid);
 		}
		else if (InventarioInfo[playerid][itemid][item_type] != ITEM_TYPE_DRONE)
		{
			updateInventory_Android(playerid);
		}
	}
	if (!IsPlayerInAndroid(playerid))
		updateInventoryText(playerid);
	
	return true;
}

serverCallback: dropAllItensType(playerid, itemtype)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++) {

		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype) {
            dropItem(playerid, itemtype, InventarioInfo[playerid][inv][item_model], InventarioInfo[playerid][inv][item_quantia], InventarioInfo[playerid][inv][item_nome], InventarioInfo[playerid][inv][item_cor1], InventarioInfo[playerid][inv][item_cor2]);
			resetItem(playerid, inv);
		}
	}

	updateInventoryText(playerid);
	return 1;
}

stock IsPlayerHaveItem(playerid, itemtype)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype)
            return true;
	}
	return false;
}

stock GetPlayerItemTypeModel(playerid, itemtype)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype) {
            return InventarioInfo[playerid][inv][item_model];
		}
	}
	return 0;
}

stock IsPlayerHaveItemModel(playerid, itemmodel, itemcor1=0, itemcor2=0)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_model] == itemmodel &&
			InventarioInfo[playerid][inv][item_cor1] == itemcor1 && InventarioInfo[playerid][inv][item_cor2] == itemcor2)
			return true;
	}
	return false;
}

stock IsPlayerHaveItemColor(playerid, itemcor1, itemcor2)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_cor1] == itemcor1 && InventarioInfo[playerid][inv][item_cor2] == itemcor2)
			return true;
	}
	return false;
}

serverCallback: ResetAllItensType(playerid, itemtype) {

	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++) {

		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype) {

			resetItem(playerid, inv);

			if (IsPlayerInInventory(playerid)) {
		    	updateSlotInventory(playerid, inv);
		    }
		}
	}

	updateInventoryText(playerid);

	return 0;
}

serverCallback: addQuantiaItem(playerid, itemtype, itemmodel, quantidade, itemnome[], itemcor1, itemcor2)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype && InventarioInfo[playerid][inv][item_model] == itemmodel
		&& InventarioInfo[playerid][inv][item_quantia] <= 1000000000 && InventarioInfo[playerid][inv][item_cor1] == itemcor1 && InventarioInfo[playerid][inv][item_cor2] == itemcor2)
		{
			if (InventarioInfo[playerid][inv][item_quantia] > 0)
			{
				InventarioInfo[playerid][inv][item_quantia] += quantidade;
			
		   		if (InventarioInfo[playerid][inv][item_quantia] <= 0) resetItem(playerid, inv);

				if (IsPlayerInInventory(playerid))
				{
					ItemSelected[playerid] = -1;
					
					if (!IsPlayerInAndroid(playerid)) updateSlotInventory(playerid, inv);
				}

                if (!IsPlayerInAndroid(playerid)) updateInventoryText(playerid);
		    	else updateInventory_Android(playerid);
		    	
		    	return true;
			}
		}
		else if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype && InventarioInfo[playerid][inv][item_model] == itemmodel
		&& InventarioInfo[playerid][inv][item_quantia] > 1000000000 && InventarioInfo[playerid][inv][item_cor1] == itemcor1 && InventarioInfo[playerid][inv][item_cor2] == itemcor2)
		{
		    if (!isInventoryFull(playerid)) return givePlayerItem(playerid, itemtype, itemmodel, quantidade, itemnome, itemcor1, itemcor2);
			else return dropItem(playerid, itemtype, itemmodel, quantidade, itemnome, itemcor1, itemcor2);
		}
		else if (!InventarioInfo[playerid][inv][item_valid])
		{
		    if (!isInventoryFull(playerid)) return givePlayerItem(playerid, itemtype, itemmodel, quantidade, itemnome, itemcor1, itemcor2);
			else return dropItem(playerid, itemtype, itemmodel, quantidade, itemnome, itemcor1, itemcor2);
		}
	}
	return false;
}

serverCallback: RemoveQuantiaItem(playerid, itemtype)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype)
		{
			if (InventarioInfo[playerid][inv][item_quantia] > 0) {
				InventarioInfo[playerid][inv][item_quantia] --;

		    	if (InventarioInfo[playerid][inv][item_quantia] <= 0) {

					resetItem(playerid, inv);
		    	}

				if (IsPlayerInInventory(playerid)) {
					ItemSelected[playerid] = -1;
		    	    updateSlotInventory(playerid, inv);
			    }

			    updateInventoryText(playerid);
			    return 1;
			}
		}
	}
	return false;
}

stock removerItemTypeModel(playerid, itemtype, itemmodel, itemcor1=0, itemcor2=0)
{
	for(new inv; inv != MAX_ITENS_INVENTARIO; inv++)
	{
		if (InventarioInfo[playerid][inv][item_valid] && InventarioInfo[playerid][inv][item_type] == itemtype && InventarioInfo[playerid][inv][item_model] == itemmodel &&
		InventarioInfo[playerid][inv][item_cor1] == itemcor1 && InventarioInfo[playerid][inv][item_cor2] == itemcor2)
		{
			if (InventarioInfo[playerid][inv][item_quantia] > 0)
			{
				InventarioInfo[playerid][inv][item_quantia] --;

		    	if (InventarioInfo[playerid][inv][item_quantia] <= 0) resetItem(playerid, inv);
				
				if (IsPlayerInInventory(playerid))
				{
					ItemSelected[playerid] = -1;
		    	    updateSlotInventory(playerid, inv);
				}

			    updateInventoryText(playerid);
			    return true;
			}
		}
	}
	return false;
}

stock IsItemUtilizavel(playerid, itemid)
{
	switch(InventarioInfo[playerid][itemid][item_type])
	{
	    case ITEM_TYPE_MOTORISTA, ITEM_TYPE_PILOTO, ITEM_TYPE_MARUJO, ITEM_TYPE_CONTRATO, ITEM_TYPE_JETPACK,
		ITEM_TYPE_CHAVEFENDA, ITEM_TYPE_CHAVEFIXA, ITEM_TYPE_CHAVEBIELA, ITEM_TYPE_CAPACETE: return false;
	}
	return 1;
}

stock IsItemDropavel(playerid, itemid)
{
	switch(InventarioInfo[playerid][itemid][item_type])
	{
	    case ITEM_TYPE_MOTORISTA, ITEM_TYPE_PILOTO, ITEM_TYPE_MARUJO, ITEM_TYPE_CAIXAPEQUENA, ITEM_TYPE_CAIXAMEDIA, ITEM_TYPE_CAIXAGRANDE, ITEM_TYPE_CAIXAGIGANTE,
		ITEM_TYPE_CAIXAGOLD, ITEM_TYPE_BAU, ITEM_TYPE_PORTAO, ITEM_TYPE_KID, ITEM_TYPE_HALLOWEEN, ITEM_TYPE_CAIXAPLATINA, ITEM_TYPE_NATAL, ITEM_TYPE_REVEILLON,
		ITEM_TYPE_ORGMES, ITEM_TYPE_CARNAVAL, ITEM_TYPE_3ANOSBPS, ITEM_TYPE_KITUFC, ITEM_TYPE_KITCOP, ITEM_TYPE_KITSEXY, ITEM_TYPE_ARRAIA, ITEM_TYPE_PAPAI,
		ITEM_TYPE_CAIXAULTIMATE, ITEM_TYPE_SACOLATHEUS, ITEM_TYPE_HALLOWEEN_PLUS, ITEM_TYPE_CONSUMIVEL, ITEM_TYPE_LIXO: return false;
	}
	return true;
}

serverCallback: droparItem(playerid, itemid)
{
	if (itemid < 0 || itemid >= MAX_ITENS_INVENTARIO)
	{
        Audio_Play(playerid, 51);
		return false;
	}

	if (InventarioInfo[playerid][itemid][item_quantia])
	{
        Audio_Play(playerid, 50);
		
        if (IsItemDropavel(playerid, itemid))
        	dropItem(playerid, InventarioInfo[playerid][itemid][item_type], InventarioInfo[playerid][itemid][item_model], InventarioInfo[playerid][itemid][item_quantia], InventarioInfo[playerid][itemid][item_nome], InventarioInfo[playerid][itemid][item_cor1], InventarioInfo[playerid][itemid][item_cor2]);

        CallLocalFunction("OnPlayerDropItem", "ddddsdd", playerid, InventarioInfo[playerid][itemid][item_type], InventarioInfo[playerid][itemid][item_model],
		InventarioInfo[playerid][itemid][item_quantia], InventarioInfo[playerid][itemid][item_nome], InventarioInfo[playerid][itemid][item_cor1], InventarioInfo[playerid][itemid][item_cor2]);

		InventarioInfo[playerid][itemid][item_quantia] = 0;
		resetItem(playerid, itemid);
		ItemSelected[playerid] = -1;
		if (!IsPlayerInAndroid(playerid))
		{
        	updateSlotInventory(playerid, itemid);
        	updateInventoryText(playerid);
		}
		else updateInventory_Android(playerid);
	} else {
	    SendClientMessage(playerid, COLOR_LIGHTRED, " * Não há itens suficiêntes para ser descartado !");
	}
	return 1;
}

serverCallback: destroyDropItens()
{
	for(new drop; drop != MAX_DROP_ITENS; drop++)
	{
	    if (DropItensInfo[drop][drop_valid] && gettime() > DropItensInfo[drop][drop_time]) destroyDropItem(drop);
	}
}

stock dropItem(playerid, type, model, quantia, itemnome[], itemcor1=0, itemcor2=0, bool:useanim = true)
{
	if (quantia < 1 || type == ITEM_TYPE_NONE) return false;

	destroyDropItens();

	new Float:pos[3];
	GetPlayerPos(playerid, pos[0], pos[1], pos[2]);

	if (!IsPlayerInInventory(playerid) && useanim) ApplyAnimation(playerid,"BOMBER","BOM_Plant_2Idle",4.1,0,1,1,0,0);

	for(new drop; drop != MAX_DROP_ITENS; drop++)
	{
	    if (!DropItensInfo[drop][drop_valid])
		{
	        new drop_string[128];

	        DropItensInfo[drop][drop_valid] = 1;

	        DropItensInfo[drop][drop_x] = pos[0] + randomfloat(2.0);
	        DropItensInfo[drop][drop_y] = pos[1] - randomfloat(2.0);
	        DropItensInfo[drop][drop_z] = pos[2] - 1.0;

	        DropItensInfo[drop][drop_type] = type;
	        DropItensInfo[drop][drop_model] = model;
	        DropItensInfo[drop][drop_quantia] = quantia;
	        DropItensInfo[drop][drop_world] = GetPlayerVirtualWorld(playerid);
	        DropItensInfo[drop][drop_house] = PlayerInfo[playerid][casa_atual];
	        
	        DropItensInfo[drop][drop_cor1] = itemcor1;
	        DropItensInfo[drop][drop_cor2] = itemcor2;

	        format(DropItensInfo[drop][drop_nome], 75, itemnome);

	        switch(type)
			{
	            case ITEM_TYPE_WEAPON: 		DropItensInfo[drop][drop_time] 	= gettime() + (45);
	            case ITEM_TYPE_EXPLOSIVO:	DropItensInfo[drop][drop_time]	= gettime() + (8	* 60);
	            case ITEM_TYPE_REMEDIO:		DropItensInfo[drop][drop_time] 	= gettime() + (8	* 60);
	            case ITEM_TYPE_RESPEITO:	DropItensInfo[drop][drop_time] 	= gettime() + (20	* 60);
	            case ITEM_TYPE_JETPACK:		DropItensInfo[drop][drop_time] 	= gettime() + (30	* 60);
	            case ITEM_TYPE_DINHEIRO:	DropItensInfo[drop][drop_time] 	= gettime() + (20	* 60);
	            case ITEM_TYPE_GRANA:		DropItensInfo[drop][drop_time] 	= gettime() + (20	* 60);
	            case ITEM_TYPE_MELHORIA:	DropItensInfo[drop][drop_time] 	= gettime() + (20	* 60);
	            case ITEM_TYPE_CONTRATO:	DropItensInfo[drop][drop_time] 	= gettime() + (12	* 60);
	            case ITEM_TYPE_SKATE:		DropItensInfo[drop][drop_time] 	= gettime() + (18	* 60);
	            default: 					DropItensInfo[drop][drop_time] 	= gettime() + (8	* 60);
	        }

	        if (type == ITEM_TYPE_WEAPON) {

                DropItensInfo[drop][drop_object] = CreateDynamicObject(ObjectsArmas[model],DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 93.7, 120.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nBala(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_EXPLOSIVO) {

                DropItensInfo[drop][drop_z] += 0.08;
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], -90.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_REMEDIO) {

                DropItensInfo[drop][drop_z] += 0.09;
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_JETPACK) {

                DropItensInfo[drop][drop_z] += 0.37;
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 90.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_GASOLINA) {

                DropItensInfo[drop][drop_z] += 0.05;
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], -90.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nLitros(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_SKATE || type == ITEM_TYPE_COMIDA || type == ITEM_TYPE_CELULAR || type == ITEM_TYPE_OCULOS || type == ITEM_TYPE_RELOGIO) {

                DropItensInfo[drop][drop_z] += 0.075;
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

				format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			}
	        else if (type == ITEM_TYPE_DRONE) {
                DropItensInfo[drop][drop_object] = CreateDynamicObject(2485, DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), -1, -1, -1, 80.0);
                format(drop_string, sizeof (drop_string), "%s", itemnome);

			}
	        else if (type == ITEM_TYPE_SKIN) {
                DropItensInfo[drop][drop_object] = CreateDynamicObject(2846, DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), -1, -1, -1, 80.0);
                format(drop_string, sizeof (drop_string), "%s", itemnome);

			} else if (type == ITEM_TYPE_ORGAO) {
                DropItensInfo[drop][drop_object] = CreateDynamicObject(model, DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), -1, -1, -1, 80.0);
                format(drop_string, sizeof (drop_string), "%s", itemnome);

			} else {

			    DropItensInfo[drop][drop_object] = CreateDynamicObject(model,DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z], 0.0, 0.0, random(360), GetPlayerVirtualWorld(playerid));

			    format(drop_string, sizeof (drop_string), "Item: %s\nUnidade(s): %d", itemnome, quantia);
			}
			DropItensInfo[drop][drop_text] = CreateDynamic3DTextLabel(drop_string, 0xFFFFFF50,
			DropItensInfo[drop][drop_x], DropItensInfo[drop][drop_y], DropItensInfo[drop][drop_z] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, GetPlayerVirtualWorld(playerid));

			return true;
	    }
	}
	return false;
}

serverCallback: destroyDropItem(itemid)
{
	if (!DropItensInfo[itemid][drop_valid]) return false;

   	DropItensInfo[itemid][drop_valid] = 0;
	DestroyDynamicObject(DropItensInfo[itemid][drop_object]);
	DestroyDynamic3DTextLabel(DropItensInfo[itemid][drop_text]);
	
	return true;
}

serverCallback: pickupItem(playerid)
{
	if (gettime() < GetPVarInt(playerid, "PickupItemFlood")) return false;

	SetPVarInt(playerid, "PickupItemFlood", gettime() + 2);

	for(new d; d != MAX_DROP_ITENS; d++)
	{
	    if (DropItensInfo[d][drop_valid] && GetPlayerVirtualWorld(playerid) == DropItensInfo[d][drop_world])
		{
	        if (IsPlayerInRangeOfPoint(playerid, 1.5, DropItensInfo[d][drop_x], DropItensInfo[d][drop_y], DropItensInfo[d][drop_z]))
			{
	            if (isInventoryFull(playerid)) return SendClientMessage(playerid, -1, "O seu inventário está cheio.");

	            ApplyAnimation(playerid, "BOMBER", "BOM_Plant_2Idle",4.1, 0, 1, 1, 0, 0);
	            
				addQuantiaItem(playerid, DropItensInfo[d][drop_type], DropItensInfo[d][drop_model], DropItensInfo[d][drop_quantia], DropItensInfo[d][drop_nome], DropItensInfo[d][drop_cor1], DropItensInfo[d][drop_cor2]);

				if (IsPlayerInInventory(playerid)) updateItensInventory(playerid);
				
    			destroyDropItem(d);

				OnPlayerPickUpItem(playerid, DropItensInfo[d][drop_type], DropItensInfo[d][drop_model], DropItensInfo[d][drop_quantia], DropItensInfo[d][drop_nome], DropItensInfo[d][drop_cor1], DropItensInfo[d][drop_cor2]);

				return true;
			}
	    }
	}
	return false;
}

serverCallback: OnPlayerPickUpItem(playerid, itemtype, modelid, quantia, itemname[], cor1, cor2)
{
	new string[90];
	
	switch(itemtype)
	{
		case ITEM_TYPE_WEAPON: format(string, sizeof string, "* Você pegou: %s, com %d bala(s)", itemname, quantia);
  		case ITEM_TYPE_MACONHA, ITEM_TYPE_COCAINA, ITEM_TYPE_CRACK: format(string, sizeof string, "* Você pegou: %s, com %d grama(s)", itemname, quantia);
		default: format(string, sizeof string, "* Você pegou: %s, com %d unidade(s)", itemname, quantia);
	}
	SendClientMessage(playerid, 0xFFDEADFF, string);
	
	format(string, sizeof string, "(Inventário): %s pegou um(a) %s | (type: %d, model: %d, cor1: %d, cor2: %d, quantia: %d).", PlayerName[playerid], itemname, itemtype, modelid, cor1, cor2, quantia);
	server_log("inventario", string);
	
	return true;
}

serverCallback: OnPlayerDropItem(playerid, itemtype, modelid, quantia, itemname[], cor1, cor2)
{
	new string[128];

	switch (itemtype)
	{
	    case ITEM_TYPE_WEAPON:
		{
			format(string, sizeof string, "* Você largou uma Arma: %s, com %d bala(s)", itemname, quantia);
		}
		case ITEM_TYPE_MACONHA, ITEM_TYPE_COCAINA, ITEM_TYPE_CRACK:
		{
			format(string, sizeof string, "* Você largou uma Droga: %s, com %d grama(s)", itemname, quantia);
		}
		case ITEM_TYPE_MOTORISTA:
		{
			format(string, sizeof string, "* Você jogou sua carteira de motorista fora !", itemname, quantia);
		}
		case ITEM_TYPE_PILOTO:
		{
			format(string, sizeof string, "* Você jogou sua licença de piloto fora !", itemname, quantia);
		}
		case ITEM_TYPE_MARUJO:
		{
			format(string, sizeof string, "* Você jogou sua licença de navegação fora !", itemname, quantia);
	    }
	    default:
	    {
	    	format(string, sizeof string, "* Você largou um Item: %s, com %d unidade(s)", itemname, quantia);
		}
	}
	SendClientMessage(playerid, 0xFFDEADFF, string);
	
	format(string, sizeof string, "(Inventário): %s largou um(a) %s | (type: %d, model: %d, cor1: %d, cor2: %d, quantia: %d).", PlayerName[playerid], itemname, itemtype, modelid, cor1, cor2, quantia);
	server_log("inventario", string);
	
	return true;
}

stock showDroparOpcoes(playerid)
{
	ShowPlayerDialog(playerid, 4300, DIALOG_STYLE_TABLIST, "Escolha uma opção",
	"{60DCB3}Jogar no lixo\t{F3F1F1}(usado próximo á uma lixeira para jogar nela)\n{60DCB3}Jogar no chão\t{F3F1F1}(usado para dropar os itens no chão)", "Prosseguir", "Cancelar");
}
