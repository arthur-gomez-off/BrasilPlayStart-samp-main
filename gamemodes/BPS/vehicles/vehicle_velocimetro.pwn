/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Velocimetro
						 ==========================

\**--------------------------------------------------------------------------**/

// (Global Textdraws velocimetro)
static Text:textVelocimetro[5];

// (Player Textdraws velocimetro)
static PlayerText:textPlayerVelocimetro[4][MAX_PLAYERS];

static Timer:velocity_Timer[MAX_PLAYERS];

static UpdatePlayerVelocimetro(playerid, vehicleid)
{
	static string_velo[15];

	format(string_velo, sizeof (string_velo), "%02d km/h", GetVehicleSpeed_v(vehicleid));
	PlayerTextDrawSetString(playerid, textPlayerVelocimetro[1][playerid], string_velo);

	format(string_velo, sizeof (string_velo), "%.0f%", GetVehicleHealthEx(vehicleid));
	PlayerTextDrawSetString(playerid, textPlayerVelocimetro[3][playerid], string_velo);

	format(string_velo, sizeof (string_velo), "%02d Litros", VehicleInfo[vehicleid][vehicleCombustivel]);
	PlayerTextDrawSetString(playerid, textPlayerVelocimetro[2][playerid], string_velo);
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
	if (newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER)
	{
	    velocity_Timer[playerid] = repeat velocimetroTimer[500](playerid);
	
	    ShowPlayerVelocimetro(playerid);
	}
	else HidePlayerVelocimetro(playerid);

	return 1;
}

stock ShowPlayerVelocimetro(playerid)
{
	PlayerTextDrawSetString(playerid, textPlayerVelocimetro[0][playerid], getVehicleName(GetPlayerVehicleID(playerid)));

	for(new text; text != 5; text++) TextDrawShowForPlayer(playerid, textVelocimetro[text]);
	for(new text; text != 4; text++) PlayerTextDrawShow(playerid, textPlayerVelocimetro[text][playerid]);
	
	return true;
}

stock HidePlayerVelocimetro(playerid)
{
	for(new text; text != 5; text++) TextDrawHideForPlayer(playerid, textVelocimetro[text]);
	for(new text; text != 4; text++) PlayerTextDrawHide(playerid, textPlayerVelocimetro[text][playerid]);

	return true;
}

timer velocimetroTimer[500](playerid)
{
    static vehicleid;

    if (GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		if ((vehicleid = GetPlayerVehicleID(playerid)) != INVALID_VEHICLE_ID)
		{
		    if (GetVehicleMotor(vehicleid) && !PlayerCaminhao[playerid][caminhaoValid] && !IsABike(vehicleid) && !IsALixeiroCar(vehicleid))
				VehicleInfo[vehicleid][vehicleCombUpdate]++;
			
		   	if (VehicleInfo[vehicleid][vehicleCombUpdate] > 100)
		   	{
		   	    VehicleInfo[vehicleid][vehicleCombUpdate] = 0;
		   	
				if (VehicleInfo[vehicleid][vehicleCombustivel] < 2)
				{
			  		GetVehicleParamsEx(vehicleid, vehicleMotor, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);
			       	SetVehicleParamsEx(vehicleid, VEHICLE_PARAMS_OFF, vehicleFarol, vehicleAlarme, vehiclePortas, vehicleCapo, vehiclePortaMalas, vehicleObjetivo);

					SendClientMessage(playerid, -1, "O motor do veículo falhou por falta de combustível...");
					SendClientMessage(playerid, -1, "Você pode ir no posto mais próximo e comprar galão, ou usar: /servico mecanico.");
				
					PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
				}
				else if (VehicleInfo[vehicleid][vehicleCombustivel] < 11)
				{
					PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
			  	}
			  	else VehicleInfo[vehicleid][vehicleCombustivel]--;
			}

			UpdatePlayerVelocimetro(playerid, vehicleid);
		}
	}
	else if (GetPlayerState(playerid) == PLAYER_STATE_PASSENGER)
	{
	    if ((vehicleid = GetPlayerVehicleID(playerid)) != INVALID_VEHICLE_ID)
		{
	    	UpdatePlayerVelocimetro(playerid, vehicleid);
 		}
	}
	else stop velocity_Timer[playerid];
	
	return true;
}

hook OnPlayerConnect(playerid)
{
	textPlayerVelocimetro[0][playerid] = CreatePlayerTextDraw(playerid,615.000000, 385.000000-8.0, "Nenhum");
	PlayerTextDrawAlignment(playerid,textPlayerVelocimetro[0][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textPlayerVelocimetro[0][playerid], 0);
	PlayerTextDrawFont(playerid,textPlayerVelocimetro[0][playerid], 1);
	PlayerTextDrawLetterSize(playerid,textPlayerVelocimetro[0][playerid], 0.330000, 1.299999);
	PlayerTextDrawColor(playerid,textPlayerVelocimetro[0][playerid], -156);
	PlayerTextDrawSetOutline(playerid,textPlayerVelocimetro[0][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textPlayerVelocimetro[0][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textPlayerVelocimetro[0][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textPlayerVelocimetro[0][playerid], 0);

	textPlayerVelocimetro[1][playerid] = CreatePlayerTextDraw(playerid,615.000000, 399.000000-8.0, "000 km/h");
	PlayerTextDrawAlignment(playerid,textPlayerVelocimetro[1][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textPlayerVelocimetro[1][playerid], 0);
	PlayerTextDrawFont(playerid,textPlayerVelocimetro[1][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textPlayerVelocimetro[1][playerid], 0.250000, 1.299999);
	PlayerTextDrawColor(playerid,textPlayerVelocimetro[1][playerid], -156);
	PlayerTextDrawSetOutline(playerid,textPlayerVelocimetro[1][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textPlayerVelocimetro[1][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textPlayerVelocimetro[1][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textPlayerVelocimetro[1][playerid], 0);

	textPlayerVelocimetro[2][playerid] = CreatePlayerTextDraw(playerid,615.000000, 413.000000-8.0, "0 litros");
	PlayerTextDrawAlignment(playerid,textPlayerVelocimetro[2][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textPlayerVelocimetro[2][playerid], 0);
	PlayerTextDrawFont(playerid,textPlayerVelocimetro[2][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textPlayerVelocimetro[2][playerid], 0.250000, 1.299999);
	PlayerTextDrawColor(playerid,textPlayerVelocimetro[2][playerid], -156);
	PlayerTextDrawSetOutline(playerid,textPlayerVelocimetro[2][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textPlayerVelocimetro[2][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textPlayerVelocimetro[2][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textPlayerVelocimetro[2][playerid], 0);

	textPlayerVelocimetro[3][playerid] = CreatePlayerTextDraw(playerid,615.000000, 427.000000-8.0, "0%");
	PlayerTextDrawAlignment(playerid,textPlayerVelocimetro[3][playerid], 3);
	PlayerTextDrawBackgroundColor(playerid,textPlayerVelocimetro[3][playerid], 0);
	PlayerTextDrawFont(playerid,textPlayerVelocimetro[3][playerid], 2);
	PlayerTextDrawLetterSize(playerid,textPlayerVelocimetro[3][playerid], 0.250000, 1.299999);
	PlayerTextDrawColor(playerid,textPlayerVelocimetro[3][playerid], -156);
	PlayerTextDrawSetOutline(playerid,textPlayerVelocimetro[3][playerid], 0);
	PlayerTextDrawSetProportional(playerid,textPlayerVelocimetro[3][playerid], 1);
	PlayerTextDrawSetShadow(playerid,textPlayerVelocimetro[3][playerid], 1);
	PlayerTextDrawSetSelectable(playerid,textPlayerVelocimetro[3][playerid], 0);
	
	return 1;
}

public OnGameModeInit()
{
	textVelocimetro[0] = TextDrawCreate(379.000000, 378.000000-8.0, "i");
	TextDrawBackgroundColor(textVelocimetro[0], 0);
	TextDrawFont(textVelocimetro[0], 2);
	TextDrawLetterSize(textVelocimetro[0], 28.800073, 2.600000);
	TextDrawColor(textVelocimetro[0], 80);
	TextDrawSetOutline(textVelocimetro[0], 0);
	TextDrawSetProportional(textVelocimetro[0], 1);
	TextDrawSetShadow(textVelocimetro[0], 1);
	TextDrawSetSelectable(textVelocimetro[0], 0);

	textVelocimetro[1] = TextDrawCreate(379.000000, 392.000000-8.0, "i");
	TextDrawBackgroundColor(textVelocimetro[1], 0);
	TextDrawFont(textVelocimetro[1], 2);
	TextDrawLetterSize(textVelocimetro[1], 28.800073, 2.600000);
	TextDrawColor(textVelocimetro[1], 80);
	TextDrawSetOutline(textVelocimetro[1], 0);
	TextDrawSetProportional(textVelocimetro[1], 1);
	TextDrawSetShadow(textVelocimetro[1], 1);
	TextDrawSetSelectable(textVelocimetro[1], 0);

	textVelocimetro[2] = TextDrawCreate(379.000000, 406.000000-8.0, "i");
	TextDrawBackgroundColor(textVelocimetro[2], 0);
	TextDrawFont(textVelocimetro[2], 2);
	TextDrawLetterSize(textVelocimetro[2], 28.800073, 2.600000);
	TextDrawColor(textVelocimetro[2], 80);
	TextDrawSetOutline(textVelocimetro[2], 0);
	TextDrawSetProportional(textVelocimetro[2], 1);
	TextDrawSetShadow(textVelocimetro[2], 1);
	TextDrawSetSelectable(textVelocimetro[2], 0);

	textVelocimetro[3] = TextDrawCreate(379.000000, 420.000000-8.0, "i");
	TextDrawBackgroundColor(textVelocimetro[3], 0);
	TextDrawFont(textVelocimetro[3], 2);
	TextDrawLetterSize(textVelocimetro[3], 28.800073, 2.600000);
	TextDrawColor(textVelocimetro[3], 80);
	TextDrawSetOutline(textVelocimetro[3], 0);
	TextDrawSetProportional(textVelocimetro[3], 1);
	TextDrawSetShadow(textVelocimetro[3], 1);
	TextDrawSetSelectable(textVelocimetro[3], 0);

	textVelocimetro[4] = TextDrawCreate(531.000000, 387.000000-8.0, "Carro~n~~n~Velocidade~n~~n~Combustivel~n~~n~Lataria");
	TextDrawAlignment(textVelocimetro[4], 3);
	TextDrawBackgroundColor(textVelocimetro[4], 0);
	TextDrawFont(textVelocimetro[4], 2);
	TextDrawLetterSize(textVelocimetro[4], 0.210000, 0.799999);
	TextDrawColor(textVelocimetro[4], -186);
	TextDrawSetOutline(textVelocimetro[4], 0);
	TextDrawSetProportional(textVelocimetro[4], 1);
	TextDrawSetShadow(textVelocimetro[4], 1);
	TextDrawSetSelectable(textVelocimetro[4], 0);

 	#if defined veloOnGameModeInit
	    return veloOnGameModeInit();
	#else
		return 1;
	#endif
}
#if defined _ALS_OnGameModeInit
	#undef OnGameModeInit
#else
	#define _ALS_OnGameModeInit
#endif
#define OnGameModeInit veloOnGameModeInit
#if defined veloOnGameModeInit
	forward veloOnGameModeInit();
#endif

stock GetPlayerVehicleSpeed_v(playerid)
{
	if (IsPlayerInAnyVehicle(playerid))
    	return GetVehicleSpeed_v(GetPlayerVehicleID(playerid));

	new Float:xPos[3];
	GetPlayerVelocity(playerid, xPos[0], xPos[1], xPos[2]);
	return floatround(floatsqroot(xPos[0] * xPos[0] + xPos[1] * xPos[1] + xPos[2] * xPos[2]) * 135.00);
}

stock GetVehicleSpeed_v(vehicleid)
{
	new Float:xPos[3];
	GetVehicleVelocity(vehicleid, xPos[0], xPos[1], xPos[2]);
	return floatround(floatsqroot(xPos[0] * xPos[0] + xPos[1] * xPos[1] + xPos[2] * xPos[2]) * 135.00);
}
