


		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Última modificação: 08/04/2019 (por Theus_Crazzy)
						|         \   |   /       \          \                      Versão atual do módulo: 0.5b
						|    ____  |  |   |        \_____    /                          dimmy_scarface (Criador do módulo)
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Atualizações e modificações do módulo)
						|_________/   |___|        \_________/                                  Módulo: Drones (veículos de inventário)


		____________________________________________________________________________________________________________________________________________*/




enum droneEnum
{
	bool:droneValid,
	droneId,
	droneModel,
}
stock PlayerDrone[MAX_PLAYERS][droneEnum];

stock GivePlayerDrone(playerid, modelid, nameDrone[] = "Nenhum")
{
	if (isInventoryFull(playerid)) return false; // Verificando se o inventário está cheio.

	return givePlayerItem(playerid, ITEM_TYPE_DRONE, modelid, 1, nameDrone); // Setando o item para o jogador.
}

stock IsPlayerInDrone(playerid) return PlayerDrone[playerid][droneValid];

stock SetPlayerDrone(playerid, modelid, cor1, cor2)
{
	if (IsPlayerInDrone(playerid)) return SendClientMessage(playerid, COLOR_LIGHTRED, "Você já está usando um veículo de inventário."), false;
	
	if ((GetPlayerAnimationIndex(playerid) >= 260 && GetPlayerAnimationIndex(playerid) <= 262)) return false;

	if (GetPlayerInterior(playerid) != 0 && GetPlayerVirtualWorld(playerid) != 0) // && GetPlayerInterior(playerid) != 7 && GetPlayerVirtualWorld(playerid) != 10056
		return SendClientMessage(playerid, COLOR_LIGHTRED, "Você não está em um local adequado para usar seu veículo de inventário"), false;
		
	if (PlayerInfo[playerid][pTraining]) return SendClientMessage(playerid, -1, "Você não pode usar veículo de inventário no momento."), false;

	if (gettime() < GetPVarInt(playerid, "VarDano")) return SendClientMessage(playerid, -1, "Você não pode usar veículo de inventário em combate."), false;
	
	if (GetPlayerInterior(playerid) == 7 && GetPlayerVirtualWorld(playerid) == 10056 && GetPlayerMoney(playerid) < 10000)
		return SendClientMessage(playerid, -1, "Você precisa ter $10.000 para usar veículos nesse local."), false;

	// Pegar a posição
	static Float:playerPos[4], Float:diminuirZ;
	GetPlayerPos(playerid, playerPos[0], playerPos[1], playerPos[2]);
	GetPlayerFacingAngle(playerid, playerPos[3]);
	
	switch (modelid)
	{
	    case 548, 515: 				diminuirZ = playerPos[2] + 0.3;
	    case 460, 553, 512: 		diminuirZ = playerPos[2] + 0.9;
	    default: 					diminuirZ = playerPos[2] - 0.5;
	}

    // Limpa as animações e special action para não ter bugs
    ClearAnimations(playerid), SetPlayerSpecialAction(playerid, 0);
    
	// Esconder o inventario
	hideInventory(playerid);

	// Informações
	PlayerDrone[playerid][droneValid] = true;
	PlayerDrone[playerid][droneId]    = CreateVehicle(modelid, playerPos[0], playerPos[1], diminuirZ, playerPos[3], cor1, cor2, -1);
    ligarCarro(PlayerDrone[playerid][droneId]);
    
    RemoveVehicleXenon(PlayerDrone[playerid][droneId]);
    ResetVehicleNeon(PlayerDrone[playerid][droneId]);

    // No interior da 8-Track Stadium
    if (GetPlayerInterior(playerid) == 7 && GetPlayerVirtualWorld(playerid) == 10056)
	{
    	LinkVehicleToInterior(PlayerDrone[playerid][droneId], GetPlayerInterior(playerid));
    	SetVehicleVirtualWorld(PlayerDrone[playerid][droneId], GetPlayerVirtualWorld(playerid));
        SendClientMessage(playerid, -1, "Você pagou {00AA00}$10.000 {FFFFFF}para a {00BFFF}8-Track Stadium");
    	GivePlayerMoney(playerid, -10000); DepositPropertie(playerid, 10000);
	}

	// Colocar o jogador no drone
	PutPlayerInVehicle(playerid, PlayerDrone[playerid][droneId], 0);
	
	// Abastece o veículo
	VehicleInfo[GetPlayerVehicleID(playerid)][vehicleCombustivel] = 100;

	// Enviar uma mensagem
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "Você está em seu veículo de inventário. Aperte ENTER para desliga-lo.");
	
	return 1;
}

stock CancelPlayerDrone(playerid)
{
    if (!IsPlayerInDrone(playerid)) return false; // Verifica se o jogador está em um drone (veículo de inventário).
    
    PlayerDrone[playerid][droneValid] = false; // Remove o jogador do drone (veículo de inventário).

    return DestroyVehicle(PlayerDrone[playerid][droneId]); // Destruir o drone (veículo de inventário).
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if (IsPlayerInDrone(playerid))
	{
	    if ((newkeys & 16))
		{
	       	CancelPlayerDrone(playerid);
	        
	       	SendClientMessage(playerid, COLOR_LIGHTRED, "* Você desligou seu veículo de brinquedo!");
	    }
	    else if ((newkeys & 1))
		{
		    new droneID = PlayerDrone[playerid][droneId];

	        if (GetVehicleModel(droneID) != 425 && GetVehicleModel(droneID) != 520 && GetVehicleModel(droneID) != 476 && GetVehicleModel(droneID) != 447 && GetVehicleModel(droneID) != 481
			&& GetVehicleModel(droneID) != 509 && GetVehicleModel(droneID) != 510)
			{
			    CancelPlayerDrone(playerid);

		        SendClientMessage(playerid, COLOR_LIGHTRED, "* Você desligou seu veículo de brinquedo!");
			}
		}
	}

 	#if defined drOnPlayerKeyStateChange
 	    return drOnPlayerKeyStateChange(playerid, newkeys, oldkeys);
	#else
	    return 1;
 	#endif
}
#if defined _ALS_OnPlayerKeyStateChange
	#undef OnPlayerKeyStateChange
#else
    #define _ALS_OnPlayerKeyStateChange
#endif
#define OnPlayerKeyStateChange drOnPlayerKeyStateChange
#if defined drOnPlayerKeyStateChange
	forward drOnPlayerKeyStateChange(playerid, newkeys, oldkeys);
#endif
