/* ---------------------------------------------------------------------------------

		FIX VARIÁVEIS - v0.0.5-A		(Last Update: 17/12/2019)
			by: Theus_Crazzy

--------------------------------------------------------------------------------- */

#if defined _FixVariaveis_included
    #endinput
#endif

#define _FixVariaveis_included

#include 		<			a_samp			>
#include		"	../include/a_mysql.inc	"    			/*		Include mySQLD		*/

#define 				serverCallback:%0(%1) 		forward %0(%1); public %0(%1)
#define 				PlayerToPoint(%1,%2,%3)     IsPlayerInRangeOfPoint(%2,%1,%3)

#define 		UpperWords(%0) 			for(new  sl, bn = strlen(%0); sl != bn; ++sl) %0[sl] = toupper(%0[sl])

#define			MAX_PLAYER_IP			20

native gpci(playerid, serial[], maxlen);		// Native	(Pegar o serial do PC do jogador)

new PlayerName[MAX_PLAYERS][MAX_PLAYER_NAME];	// Variável	(Pegar o nick do jogador)
new PlayerIP[MAX_PLAYERS][MAX_PLAYER_IP];		// Variável	(Pegar o IP do jogador)

// Nativas

native IsValidVehicle(vehicleid);

/* ---------------------------------------------------------------------------------

		VEHICLE SIDE		(Last Update: Desconhecido)
			by: ipsBruno & MP2

--------------------------------------------------------------------------------- */

#if !defined gpci
    native gpci(playerid, value[], len);
#endif

enum
{
	VEHICLE_BACK, VEHICLE_FRONT, VEHICLE_LEFT, VEHICLE_RIGHT
}

GetPlayerVehicleSide(playerid, vehicleid)
{
	static Float:x[5],Float:y[5],Float:z[5];

	GetPosBetweenVehicle(vehicleid, x[0], y[0], z[0],.dangle = -180.0); // atras
	GetPosBetweenVehicle(vehicleid, x[1], y[1], z[1],.dangle = -000.0); // frente
	GetPosBetweenVehicle(vehicleid, x[2], y[2], z[2],.dangle = -090.0); // esquerda
	GetPosBetweenVehicle(vehicleid, x[3], y[3], z[3],.dangle =  090.0); // direita

	z[0] = GetPlayerDistanceFromPoint(playerid, x[0], y[0], z[0]);
	z[1] = GetPlayerDistanceFromPoint(playerid, x[1], y[1], z[1]);
	z[2] = GetPlayerDistanceFromPoint(playerid, x[2], y[2], z[2]);
	z[3] = GetPlayerDistanceFromPoint(playerid, x[3], y[3], z[3]);

	if(z[0]<z[1])
	if(z[0]<z[2])
	if(z[0]<z[3])
	return VEHICLE_FRONT;

	if(z[1]<z[2])
	if(z[1]<z[3])
	return VEHICLE_BACK;


	if(z[2]<z[3])
	return VEHICLE_LEFT;

	return VEHICLE_RIGHT;
}

stock GetPosBetweenVehicle(vehicleid, &Float:x, &Float:y, &Float:z, Float:offset=0.5, Float:dangle = 0.0)
{
	new Float:vehicleSize[3], Float:vehiclePos[3];
	GetVehiclePos(vehicleid, vehiclePos[0], vehiclePos[1], vehiclePos[2]);
	GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_SIZE, vehicleSize[0], vehicleSize[1], vehicleSize[2]);
	GetXYBehindVehicle(vehicleid, vehiclePos[0], vehiclePos[1], (vehicleSize[1]/2)+offset, dangle);
	x = vehiclePos[0];
	y = vehiclePos[1];
	z = vehiclePos[2];
	return 1;
}

GetXYBehindVehicle(vehicleid, &Float:q, &Float:w, Float:distance, Float:dangle = 0.0)
{
	new Float:a;
	GetVehiclePos(vehicleid, q, w, a);
	GetVehicleZAngle(vehicleid, a);
	q += (distance * -floatsin(-a-dangle, degrees));
	w += (distance * -floatcos(-a-dangle, degrees));
}

/*static GivePlayerCash(playerid, quantia)
{
	if (quantia > 0)
		PlayerInfo[playerid][pCashVip] += quantia;
	else
		PlayerInfo[playerid][pCashVio] -= quantia;

	new string[30];

	format(string, sizeof string, "~w~~h~Cash ~b~~h~%s", FormatGrana(PlayerInfo[playerid][pCashVip]));
	PlayerTextDrawSetString(playerid, textPlayerCash[playerid], string);
}*/

stock BPS_Kick(playerid) return SetTimerEx("Kick_Ex", 110, 0, "i", playerid);
serverCallback: Kick_Ex(playerid) return Kick(playerid);

#define 	Kick        	BPS_Kick

/* --------------------------------------------------------------------------------- */