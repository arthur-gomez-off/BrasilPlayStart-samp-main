/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Carros
						 ==========================

\**--------------------------------------------------------------------------**/

new
	vehicleMotor,
	vehicleFarol,
	vehicleAlarme,
	vehiclePortas,
	vehicleCapo,
	vehiclePortaMalas,
	vehicleObjetivo
;

new gLastCar[MAX_PLAYERS] = {INVALID_VEHICLE_ID, ...};
new gLastDriver[MAX_VEHICLES] = {INVALID_PLAYER_ID, ...};

static const vehicles_Names[212][] =
{
    {"Landstalker"},{"Bravura"},{"Buffalo"},{"Linerunner"},{"Perrenial"},{"Sentinel"},{"Dumper"},
    {"Firetruck"},{"Trashmaster"},{"Stretch"},{"Manana"},{"Infernus"},{"Voodoo"},{"Pony"},{"Mule"},
    {"Cheetah"},{"Ambulance"},{"Leviathan"},{"Moonbeam"},{"Esperanto"},{"Taxi"},{"Washington"},
    {"Bobcat"},{"Mr Whoopee"},{"BF Injection"},{"Hunter"},{"Premier"},{"Enforcer"},{"Securicar"},
    {"Banshee"},{"Predator"},{"Bus"},{"Rhino"},{"Barracks"},{"Hotknife"},{"Trailer 1"},{"Previon"},
    {"Coach"},{"Cabbie"},{"Stallion"},{"Rumpo"},{"RC Bandit"},{"Romero"},{"Packer"},{"Monster"},
    {"Admiral"},{"Squalo"},{"Seasparrow"},{"Pizzaboy"},{"Tram"},{"Trailer 2"},{"Turismo"},
    {"Speeder"},{"Reefer"},{"Tropic"},{"Flatbed"},{"Yankee"},{"Caddy"},{"Solair"},{"Berkley's RC Van"},
    {"Skimmer"},{"PCJ-600"},{"Faggio"},{"Freeway"},{"RC Baron"},{"RC Raider"},{"Glendale"},{"Oceanic"},
    {"Sanchez"},{"Sparrow"},{"Patriot"},{"Quad"},{"Coastguard"},{"Dinghy"},{"Hermes"},{"Sabre"},
    {"Rustler"},{"ZR-350"},{"Walton"},{"Regina"},{"Comet"},{"BMX"},{"Burrito"},{"Camper"},{"Marquis"},
    {"Baggage"},{"Dozer"},{"Maverick"},{"News Chopper"},{"Rancher"},{"FBI Rancher"},{"Virgo"},{"Greenwood"},
    {"Jetmax"},{"Hotring"},{"Sandking"},{"Blista Compact"},{"Police Maverick"},{"Boxville"},{"Benson"},
    {"Mesa"},{"RC Goblin"},{"Hotring Racer A"},{"Hotring Racer B"},{"Bloodring Banger"},{"Rancher"},
    {"Super GT"},{"Elegant"},{"Journey"},{"Bike"},{"Mountain Bike"},{"Beagle"},{"Cropdust"},{"Stunt"},
    {"Tanker"}, {"Roadtrain"},{"Nebula"},{"Majestic"},{"Buccaneer"},{"Shamal"},{"Hydra"},{"FCR-900"},
    {"NRG-500"},{"HPV1000"},{"Cement Truck"},{"Tow Truck"},{"Fortune"},{"Cadrona"},{"FBI Truck"},
    {"Willard"},{"Forklift"},{"Tractor"},{"Combine"},{"Feltzer"},{"Remington"},{"Slamvan"},
    {"Blade"},{"Freight"},{"Streak"},{"Vortex"},{"Vincent"},{"Bullet"},{"Clover"},{"Sadler"},
    {"Firetruck LA"},{"Hustler"},{"Intruder"},{"Primo"},{"Cargobob"},{"Tampa"},{"Sunrise"},{"Merit"},
    {"Utility"},{"Nevada"},{"Yosemite"},{"Windsor"},{"Monster A"},{"Monster B"},{"Uranus"},{"Jester"},
    {"Sultan"},{"Stratum"},{"Elegy"},{"Raindance"},{"RC Tiger"},{"Flash"},{"Tahoma"},{"Savanna"},
    {"Bandito"},{"Freight Flat"},{"Streak Carriage"},{"Kart"},{"Mower"},{"Duneride"},{"Sweeper"},
    {"Broadway"},{"Tornado"},{"AT-400"},{"DFT-30"},{"Huntley"},{"Stafford"},{"BF-400"},{"Newsvan"},
    {"Tug"},{"Trailer 3"},{"Emperor"},{"Wayfarer"},{"Euros"},{"Hotdog"},{"Club"},{"Freight Carriage"},
    {"Trailer 3"},{"Andromada"},{"Dodo"},{"RC Cam"},{"Launch"},{"Police Car (LSPD)"},{"Police Car (SFPD)"},
    {"Police Car (LVPD)"},{"Police Ranger"},{"Picador"},{"S.W.A.T. Van"},{"Alpha"},{"Phoenix"},{"Glendale"},
    {"Sadler"},{"Luggage Trailer A"},{"Luggage Trailer B"},{"Stair Trailer"},{"Boxville"},{"Farm Plow"},
    {"Utility Trailer"}
};

stock getVehicleName(vehicleid)
{
	new vehmodel = GetVehicleModel(vehicleid);
	new nameVeh[75];

	if (vehmodel < 400 || vehmodel > 611) {
		strcat(nameVeh, "Nenhum");
		return nameVeh;
	}
	strcat(nameVeh, vehicles_Names[vehmodel - 400]);
	return nameVeh;
}

stock getVehicleModelName(vehmodel)
{
	new nameVeh[75];

	if (vehmodel < 400 || vehmodel > 611) {
		strcat(nameVeh, "Nenhum");
		return nameVeh;
	}
	strcat(nameVeh, vehicles_Names[vehmodel - 400]);
	return nameVeh;
}

enum vehicleEnum
{
	vehicleLock,
	vehicleCombustivel,
	vehicleCombUpdate,
};
new VehicleInfo[MAX_VEHICLES][vehicleEnum];

new
	dinheiroStrongCar[MAX_VEHICLES],
	Text3D:textStrongCar[2]
;

new bool:Plataforma[MAX_VEHICLES];
new vanEquipamentos[MAX_VEHICLES];
new vanEquipamentosTime[MAX_VEHICLES];
new vLastShooter[MAX_VEHICLES] = {INVALID_PLAYER_ID, ...};
new vehTrunkCounter[MAX_VEHICLES] = 1;
new vehTrunk[MAX_VEHICLES][MAX_TRUNK_SLOTS];
new vehTrunkAmmo[MAX_VEHICLES][MAX_TRUNK_SLOTS];
new Float:vehTrunkArmour[MAX_VEHICLES];
new vehTrunkDroga[MAX_VEHICLES];
new vehTrunkMaterial[MAX_VEHICLES];
new CarrosAdmin[10];


//------------------------- (Sistema de caminhoneiros) -------------------------

new CaminhoesAtivos = 0;

enum caminhaoEnum
{
	bool:caminhaoValid,
	caminhaoId, carretaId,
	caminhaoCarga,
	caminhaoMaxCarga,
}
stock PlayerCaminhao[MAX_PLAYERS][caminhaoEnum];

enum CaminhaoEnum
{
	bool: caminhaoVALID,
	bool: carretaVALID,
}
stock VehicleCaminhao[MAX_VEHICLES][CaminhaoEnum];

stock CancelPlayerCaminhao(playerid)
{
    if (!PlayerCaminhao[playerid][caminhaoValid]) return false; // Verifica se o jogador está em um caminhão (veículo de trabalho).

    PlayerCaminhao[playerid][caminhaoCarga] = 0; // Perde a carga do caminhão

    VehicleCaminhao[PlayerCaminhao[playerid][caminhaoId]][caminhaoVALID] = false, VehicleCaminhao[PlayerCaminhao[playerid][carretaId]][carretaVALID] = false;

    DisableRemoteVehicleCollisions(playerid, 0); // Habilita as colisões com veículos para o player.

    CaminhoesAtivos--; // Controle e limitação do aluguel de caminhões.

    PlayerCaminhao[playerid][caminhaoValid] = false; // Remove o jogador do caminhão (veículo de inventário).

    DestroyVehicle(PlayerCaminhao[playerid][caminhaoId]); // Destruir o caminhão (veículo de trabalho).
    DestroyVehicle(PlayerCaminhao[playerid][carretaId]); // Destruir a carreta (veículo de trabalho).

    return true;
}

enum somI
{
	bool:  		somCreated,
	Float: 		somX,
	Float: 		somY,
	Float: 		somZ,
	Float:      somVida,
	Text3D:  	somText,
	somLink     [256],
	somVolume,
	somID,
	somWorld,
	somObject,
};

new bool: OuvindoSom[MAX_PLAYERS];
new SomInfo[MAX_SOUNDS][somI], vSoundPlayer[MAX_PLAYERS][MAX_VEHICLES];

enum vSoundEnum
{
	vSound_URL[144],
	Float:vSound_Range,
	vSound_Object,
	bool:vSoundSet_Object,
}
new vSoundInfo[MAX_VEHICLES][vSoundEnum];
new Iterator:vSoundPlayerValid<MAX_PLAYERS>;
new Iterator:vSoundVehicleValid<MAX_VEHICLES>;

CMD:motor(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");

	new vehicleid = GetPlayerVehicleID(playerid);

    if (VehicleInfo[vehicleid][vehicleCombustivel] < 2) return SendClientMessage(playerid, -1, "O veículo está sem combustível, vá até um posto {00BFFF}/gps {FFFFFF}e compre um galão de 5 litros.");

    GetVehicleParamsEx(vehicleid, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
    
	new string[128];
    
	if (!vehicleMotor)
  	{
  		if(!CheckChave(playerid, vehicleid))
  		{
      		SetVehicleParamsEx(vehicleid, VEHICLE_PARAMS_ON, VEHICLE_PARAMS_ON, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
      		
      		format(string, sizeof(string), "%s ligou o motor de seu veículo", PlayerName[playerid]);
			SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);
		}
    }
    else
    {
     	SetVehicleParamsEx(vehicleid, VEHICLE_PARAMS_OFF, VEHICLE_PARAMS_OFF, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
     	
        format(string, sizeof(string), "%s desligou o motor de seu veículo", PlayerName[playerid]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);
    }
    return true;
}

CMD:farol(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");
    
	GetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
	
	if (vehicleFarol)
	{
    	SetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, VEHICLE_PARAMS_OFF, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
    	SendClientMessage(playerid, -1, "Você desligou os farois deste veículo.");
	}
    else
	{
        SetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, VEHICLE_PARAMS_ON, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
        SendClientMessage(playerid, -1, "Você ligou os farois deste veículo.");
    }
    return true;
}


CMD:janelas(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");
    
    new carJanelas[4];
    GetVehicleParamsCarWindows(GetPlayerVehicleID(playerid), carJanelas[0], carJanelas[1], carJanelas[2], carJanelas[3]);
    
	if (!carJanelas[0])
	{
        SetVehicleParamsCarWindows(GetPlayerVehicleID(playerid), 1, 1, 1, 1);
    	SendClientMessage(playerid, -1, "Você fechou as janelas deste veículo.");
	}
    else
	{
	    SetVehicleParamsCarWindows(GetPlayerVehicleID(playerid), 0, 0, 0, 0);
        SendClientMessage(playerid, -1, "Você abriu as janelas desse veículo.");
    }
    return true;
}

CMD:menucarro(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");

	GetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);

	new carJanelas[4];

	GetVehicleParamsCarWindows(GetPlayerVehicleID(playerid), carJanelas[0], carJanelas[1], carJanelas[2], carJanelas[3]);

	MEGAString [0] = EOS;

	strcat(MEGAString, "Parte\tStatus\n");

	if (!vehicleMotor)				strcat(MEGAString, "MOTOR\t{FF0000}Desligado\n");
	else 							strcat(MEGAString, "MOTOR\t{00FF00}Ligado\n");

	if (!vehicleFarol)				strcat(MEGAString, "FAROL\t{FF0000}Desligado\n");
	else 							strcat(MEGAString, "FAROL\t{00FF00}Acendido\n");

	if (!vehicleAlarme)				strcat(MEGAString, "ALARME\t{FF0000}Desligado\n");
	else 							strcat(MEGAString, "ALARME\t{00FF00}Ligado\n");

	if (!vehicleCapo)				strcat(MEGAString, "CAPÔ\t{FF0000}Fechado\n");
	else 							strcat(MEGAString, "CAPÔ\t{00FF00}Aberto\n");

	if (!vehiclePortaMalas)			strcat(MEGAString, "PORTA-MALAS\t{FF0000}Fechado\n");
	else 							strcat(MEGAString, "PORTA-MALAS\t{00FF00}Aberto\n");

	if (carJanelas[0] || carJanelas[0] == -1)
									strcat(MEGAString, "JANELAS\t{FF0000}Fechadas\n");
	else 							strcat(MEGAString, "JANELAS\t{00FF00}Abertas\n");

	if (!vehiclePortas)				strcat(MEGAString, "CHAVE\t{FF0000}Trancado\n");
	else		   					strcat(MEGAString, "CHAVE\t{00FF00}Destrancado\n");

	ShowPlayerDialog(playerid, 7852, DIALOG_STYLE_TABLIST_HEADERS, "Menu do veiculo", MEGAString, "Selecionar", "Fechar");
	
    return true;
}

CMD:capo(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");
	
	GetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
	
    if (vehicleCapo)
	{
		SetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, VEHICLE_PARAMS_OFF, vehiclePortaMalas, vehicleObjetivo);
        SendClientMessage(playerid, -1, "Você fechou o capô desse veículo.");
	}
    else
	{
        SetVehicleParamsEx(GetPlayerVehicleID(playerid), vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, VEHICLE_PARAMS_ON, vehiclePortaMalas, vehicleObjetivo);
        SendClientMessage(playerid, -1, "Você abriu o capô desse veículo.");
	}
    return true;
}

CMD:pmalas(playerid)
{
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid,-1, "Você não está dirigindo nenhum veículo.");
    
    new vehicleid = GetPlayerVehicleID(playerid);

	GetVehicleParamsEx(vehicleid, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);

	new string[128];
	
	if (vehiclePortaMalas)
	{
		SetVehicleParamsEx(vehicleid, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, VEHICLE_PARAMS_OFF, vehicleObjetivo);
		
		format(string, sizeof(string), "* %s fechou o porta-malas do carro.", PlayerName[playerid]);
	}
    else
	{
        SetVehicleParamsEx(vehicleid, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, VEHICLE_PARAMS_ON, vehicleObjetivo);
        
        format(string, sizeof(string), "* %s abriu o porta-malas do carro.", PlayerName[playerid]);
	}
	
	SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);

	foreach(new x : Player)
	{
	    if (vSoundPlayer[x][vehicleid] != 0)
		{
			if (!GetVehiclePortaMalas(vehicleid))
			{
				Audio_SetFX(x, vSoundPlayer[x][vehicleid], 2);
			}
			else
			{
				Audio_RemoveFX(x, vSoundPlayer[x][vehicleid], 2);
			}
	    }
	}
    return true;
}

stock desligarCarro(vehicle_id)
{
    GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
   	SetVehicleParamsEx(vehicle_id, VEHICLE_PARAMS_OFF, VEHICLE_PARAMS_OFF, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}
stock ligarCarro(vehicle_id)
{
    GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
   	SetVehicleParamsEx(vehicle_id, VEHICLE_PARAMS_ON, VEHICLE_PARAMS_ON, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}
stock ligarAlarme(vehicle_id)
{
    GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
   	SetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, VEHICLE_PARAMS_ON, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}
stock desligarAlarme(vehicle_id)
{
    GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
   	SetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, VEHICLE_PARAMS_OFF, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}

stock GetVehiclePortaMalas(vehicle_id)
{
	GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);

	if (vehiclePortaMalas) return true;

	return false;
}

stock GetVehicleMotor(vehicle_id)
{
	GetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);

	if (vehicleMotor) return true;

	return false;
}

serverCallback:LockCar(vehicle_id)
{
    VehicleInfo[vehicle_id][vehicleLock] = 1;

	SetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, VEHICLE_PARAMS_ON, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}

serverCallback:UnLockCar(vehicle_id)
{
    VehicleInfo[vehicle_id][vehicleLock] = 0;

    SetVehicleParamsEx(vehicle_id, vehicleMotor, vehicleFarol, vehicleAlarme, VEHICLE_PARAMS_OFF, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
}

stock Float:GetPlayerVehicleHealth(playerid)
{
	new Float:Life;
	GetVehicleHealth(GetPlayerVehicleID(playerid), Life);
	if(Life > 0 && Life <= 1000.0)
		return 10*((Life-250.0)/75);
	else if(Life > 1000)
		return (Life/10.0);
	else
		return 0.0;
}
