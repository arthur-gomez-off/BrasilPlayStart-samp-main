/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Project City
                              ® 2012 - 2016
                             Módulo: Props
						 ==========================

\**--------------------------------------------------------------------------**/

#define 		PROP_VW    					(10000)
#define 		MAX_INTERIORS				(150)
#define 		MAX_PROPERTIES  			(1000)

#define 		PROPERTY_FOLDER				"ArquivosBPS/Props/Empresas" // Location of properties file
#define 		PROPERTY_UNIQID_FILE    	"ArquivosBPS/Props/Empresas/uniqId.txt" // Location of Uniq Interior Info
#define 		DB_PROPERTIES   			"ArquivosBPS/Props/Empresas/dbProperties.db" // Location of the properties Database

#define 		MAX_TYPES       			(3)
#define 		TYPE_EMPTY      			(0)
#define 		TYPE_HOUSE 					(1)
#define 		TYPE_BUSINESS				(2)
#define 		TYPE_BANK   				(3)
#define 		TYPE_COP        			(4)
#define         BUSINESS_IMPOSTOS           120

enum // Property Type Enum
	E_P_TYPES
	{
		tIcon,
		tName[32]
	}

enum // Uniq Interiors Enum
	E_INTERIORS
	{
		inIntID,
		Float:inExit_X,
		Float:inExit_Y,
		Float:inExit_Z,
		Float:inExitA,
		inName[64]
	};

enum // Properties Enum
	E_PROPERTIES
	{
		eInterior,
		eType,
		Float:eEntX,
		Float:eEntY,
		Float:eEntZ,
		Float:eEntA,
		eUniqIntId,
		ePname[64]
	};

enum // Properties Info enum
	E_PROPERTIES_INFO
	{
	    eOwner[MAX_PLAYER_NAME],
	    eTill,
	    ePrice,
        bizzType,
	    eDate,
	    eDespesas,
	    eLock,
	    eRobbed,
		eMoneyRobbed,
		eDoor,
		propType,
		bool:eDoorOpen,
		bool:eAlarm,
		eDoorTimer,
		eDoorDestroyed,
		bool:eLaser,
		eTimerLaser,
		eLasers[13],
		Text3D:eText,
	};

//  [ uniq property id ]
new	unid;

//  [ Info empresas ]
new PropInfo[MAX_PROPERTIES][E_PROPERTIES_INFO];

//	[ Array of all the property interior info ]
new interiorInfo[MAX_INTERIORS][E_INTERIORS];

//	[ Pickup array with property id assigned via array slot ( pickupid ) ]
new propPickups[MAX_PROPERTIES] = {0};

//	[ Handles for 3D text displayed at property entrances ]
new Text3D:propTextInfo[MAX_PROPERTIES];

// 	[ Mass array of all the properties and info about them ]
new properties[MAX_PROPERTIES][E_PROPERTIES];

//	[ The last pickup the player went through so they can do /enter command ]
new lastPickup[MAX_PLAYERS] = {999};

//  [ Localizar empresa ]
new SelectEmpresa[MAX_PLAYERS][150];

//	[Propriedade atual Interior exclusivo em que o jogador está .. o padrão é -1 quando não estiver em nenhuma propriedade]
new currentInt[MAX_PLAYERS] = {0};

new	propFile[MAX_TYPES][64] =
{
	{"blank"},
	{"ArquivosBPS/Props/Empresas/businesses.txt"},
	{"ArquivosBPS/Props/Empresas/banks.txt"}
};

/********************************
*   Interior Info Functions     *
********************************/
stock Float:GetInteriorExit( id, &Float:x, &Float:y, &Float:z )
{
	if( id > MAX_INTERIORS ) return 0.0;
	else {
	    x = interiorInfo[id][inExit_X];
	    y = interiorInfo[id][inExit_Y];
	    z = interiorInfo[id][inExit_Z];
		return interiorInfo[id][inExitA];
	}
}

// Obtém informações de saída interna do ID interno da uniq. Retorna InteriorId ou -1 se interior não existir
stock GetInteriorExitInfo(uniqIntId, &Float:Exit_X, &Float:Exit_Y, &Float:Exit_Z, &Float:exitA)
{
	if (uniqIntId < MAX_INTERIORS)
	{
	    Exit_X = interiorInfo[uniqIntId][inExit_X];
	    Exit_Y = interiorInfo[uniqIntId][inExit_Y];
	    Exit_Z = interiorInfo[uniqIntId][inExit_Z];
	    exitA = interiorInfo[uniqIntId][inExitA];
		return interiorInfo[uniqIntId][inIntID];
	}
	return -1;
}


stock GetInteriorIntID(id)
{ // Gets the interior id of a uniq Interior Id :S
	if(id > MAX_INTERIORS) return -1;
	else return interiorInfo[id][inIntID];
}

stock GetInteriorName( id )
{
	new tmp[64];
	if( id > MAX_PROPERTIES ) return tmp;

	else
	{
  		format( tmp, 64, "%s", interiorInfo[id][inName] );
		return tmp;
	}
}

/********************************************************
********************************************************/

/********************************
*  	 Property Functions  		*
********************************/

stock Float:GetPropertyEntrance(id, &Float:x, &Float:y, &Float:z)
{
	if (id > MAX_PROPERTIES) return 0.0;
	x = properties[id][eEntX];
	y = properties[id][eEntY];
	z = properties[id][eEntZ];
	return properties[id][eEntA];
}

stock Float:GetPropertyExit(id, &Float:x, &Float:y, &Float:z)
{
	if (id > MAX_PROPERTIES) return 0.0;
	return GetInteriorExit(properties[id][eUniqIntId], x, y, z);
}

stock GetPropertyInteriorFileId(id)
{
	if (id > MAX_PROPERTIES) return false;
	else return properties[id][eUniqIntId];
}

stock GetPropertyInteriorId(id)
{
	if (id > MAX_PROPERTIES) return false;
	else return GetInteriorIntID(properties[id][eUniqIntId]);
}

stock GetPropertyPrice(id)
{
	if (id > MAX_PROPERTIES) return -1;
	else return PropInfo[id][ePrice];
}

stock GetPropertyOwner(id)
{
	new tmp[MAX_PLAYER_NAME];
	if (id > MAX_PROPERTIES) return tmp;
	else
	{
  		format(tmp, MAX_PLAYER_NAME, "%s", PropInfo[id][eOwner]);
		return tmp;
	}
}

stock GetPropertyName(id)
{
	new tmp[64];
	if(id > MAX_PROPERTIES) return tmp;
	else {
  		format(tmp, 64, "%s", properties[id][ePname]);
		return tmp;
	}
}

/********************************************************
********************************************************/

/********************************
*   	Database Functions	    *
********************************/

stock SetPropertyOwner(id, ownerName[])
    format(PropInfo[id][eOwner], MAX_PLAYER_NAME, ownerName);

stock IsPlayerOwnerPropertie(playerid, id)
{
	if (id < 0) return false;

    if (id > MAX_PROPERTIES) return false;

    if (!strcmp(PropInfo[id][eOwner], PlayerName[playerid], false))
        return true;

    return false;
}

stock GetPlayerCofreProp( playerid ) {

	if (IsPlayerInRangeOfPoint(playerid, 3.0, 2148.2170,1648.1301,835.3793)) {

	    return GetPVarInt(playerid, "propId");
	}

	return -1;
}
// 42801

stock FireAlarmPropertie( id ) {
	if( id > MAX_PROPERTIES || PropInfo[id][eAlarm]) return 0;

	foreach(new playerid : Player) {
	    if (IsPlayerInRangeOfPoint(playerid, 50.0, 2146.67065, 1633.03381, 835.57257) and GetPlayerVirtualWorld(playerid) == id + PROP_VW) {
	        PlayerPlaySound(playerid, 42801, 2146.67065, 1633.03381, 835.57257);
	    }
	}

	PropInfo[id][eAlarm] = true;
	SetTimerEx("HideAlarm", 10 * 60000, false, "i", id);

	return 1;
}

serverCallback: HideAlarm( id ) {
    if( id > MAX_PROPERTIES || !PropInfo[id][eAlarm]) return 0;

	foreach(new playerid : Player) {
	    if (IsPlayerInRangeOfPoint(playerid, 50.0, 2146.67065, 1633.03381, 835.57257) and GetPlayerVirtualWorld(playerid) == id + PROP_VW) {
	        PlayerPlaySound(playerid, 0, 0.0, 0.0, 0.0);
	    }
	}

    PropInfo[id][eAlarm] = false;
    return 1;
}

serverCallback: CreatePropertyeLasers(id)
{
	if(id > MAX_PROPERTIES || PropInfo [id] [eLaser]) return 0;

	PropInfo [id] [eLasers][0] = CreateDynamicObject(18643, 2139.67773, 1629.24146, 836.76978,   0.00000, 9.00000, 338.00000, id + PROP_VW);
	PropInfo [id] [eLasers][1] = CreateDynamicObject(18643, 2133.40381, 1626.73120, 836.58679,   0.00000, 25.00000, 0.00000, id + PROP_VW);
	PropInfo [id] [eLasers][2] = CreateDynamicObject(18643, 2140.05713, 1623.52380, 836.58679,   0.00000, 14.00000, 0.00000, id + PROP_VW);
	PropInfo [id] [eLasers][3] = CreateDynamicObject(18643, 2164.67578, 1619.41272, 835.66449,   0.00000, 6.00000, 203.25874, id + PROP_VW);
	PropInfo [id] [eLasers][4] = CreateDynamicObject(18643, 2154.80176, 1623.60400, 836.58679,   0.00000, 14.00000, 176.63193, id + PROP_VW);
	PropInfo [id] [eLasers][5] = CreateDynamicObject(18643, 2140.45923, 1618.59412, 836.58679,   0.00000, 11.00000, 360.00000, id + PROP_VW);
	PropInfo [id] [eLasers][6] = CreateDynamicObject(18643, 2145.46362, 1613.00623, 836.81873,   0.00000, 11.00000, 3.00000, id + PROP_VW);
	PropInfo [id] [eLasers][7] = CreateDynamicObject(18643, 2131.63281, 1614.92090, 835.72998,   0.00000, 7.00000, 360.00000, id + PROP_VW);
	PropInfo [id] [eLasers][8] = CreateDynamicObject(18643, 2154.98657, 1628.96448, 836.58679,   0.00000, 14.00000, 208.12320, id + PROP_VW);
	PropInfo [id] [eLasers][9] = CreateDynamicObject(18643, 2164.21167, 1633.04309, 835.86548,   0.00000, 9.00000, 208.00000, id + PROP_VW);
	PropInfo [id] [eLasers][10] = CreateDynamicObject(18643, 2132.06006, 1616.19385, 836.58679,   0.00000, 7.00000, 360.00000, id + PROP_VW);
	PropInfo [id] [eLasers][11] = CreateDynamicObject(18643, 2136.25342, 1612.09204, 835.38416,   0.00000, 7.00000, 60.22263, id + PROP_VW);
	PropInfo [id] [eLasers][12] = CreateDynamicObject(18643, 2145.46362, 1613.00623, 835.38416,   0.00000, 7.00000, 2.90791, id + PROP_VW);
	PropInfo [id] [eLaser]      = true;
	KillTimer(PropInfo [id] [eTimerLaser]);

	return 1;
}

stock DestroyPropertyeLasers( id, reactiveTimer = 5 * 60000 ) {
	if( id > MAX_PROPERTIES || !PropInfo [id] [eLaser]) return 0;

	for (new laser; laser != 13; laser++) {
		DestroyDynamicObject(PropInfo [id] [eLasers][laser]);
	}
	PropInfo [id] [eLaser]      = false;
	KillTimer(PropInfo [id] [eTimerLaser]);
	PropInfo [id] [eTimerLaser] = SetTimerEx("CreatePropertyeLasers", reactiveTimer, false, "i", id);

	return 1;
}

stock IsPropertyOwner( id ) {
    if( id > MAX_PROPERTIES ) return 1;

    if (!strcmp(PropInfo[id][eOwner], "Ninguém", true)) {
        return 0;
    }
    return 1;
}

stock OpenPropDoor( id , timeconsertar = 2 * 60000)
{
    if( id > MAX_PROPERTIES || PropInfo[id][eDoorDestroyed]) return 1;

	MoveDynamicObject(PropInfo[id][eDoor], 2148.6719, 1632.2874, 835.7532, 10.0, 0.0000, 0.0000, 246.6403);
	PropInfo[id][eDoorOpen] = true;

	KillTimer(PropInfo[id][eDoorTimer]);
	PropInfo[id][eDoorTimer] = SetTimerEx("ReconstroyPropDoor", timeconsertar, false, "i", id);

	return 1;
}

stock DestroyPropDoor( id , timeconsertar = 10 * 60000) {

    if( id > MAX_PROPERTIES ) return 1;

	MoveDynamicObject(PropInfo[id][eDoor], 2148.0889, 1634.7677, 834.1683, 10.0, 96.0000, -26.0000, 174.0000);
	PropInfo[id][eDoorDestroyed] = true;

	KillTimer(PropInfo[id][eDoorTimer]);
	PropInfo[id][eDoorTimer] = SetTimerEx("ReconstroyPropDoor", timeconsertar, false, "i", id);

	return 1;
}

serverCallback: ReconstroyPropDoor( id ) {

    if( id > MAX_PROPERTIES ) return 1;

    MoveDynamicObject(PropInfo[id][eDoor], 2148.09399, 1633.38513, 835.75317, 8.0, 0.00000, 0.00000, 180.36060);
    PropInfo[id][eDoorDestroyed] = false;
    PropInfo[id][eDoorOpen] 	 = false;
    KillTimer(PropInfo[id][eDoorTimer]);

    return 1;
}

stock DepositPropertie(playerid, quantia)
{
	new id = currentInt[playerid];
	
	if (id < 0) return false;

    if (id > MAX_PROPERTIES || quantia < 1) return false;

	if (IsPlayerOwnerPropertie(playerid, id)) return false;

	if (id != -1)
	{
	    PropInfo[id][eTill] += quantia;
		atualizarPropText( id );
		savePropertie( id );

		return 1;
	}

	new string[128];

	format(string, sizeof(string), "Propriedade %d: O jogador %s deu $%s de lucro para a propriedade.", id, PlayerName[playerid], FormatGrana(quantia));
    server_log("lucros_prop", string);

	return 0;
}

stock CountProperties(playerid) {
	new countp;
	for ( new prop; prop != unid; prop++ ) {
	    if (IsPlayerOwnerPropertie(playerid, prop) ) {
	        countp ++;
	    }
	}
	return countp;
}
/********************************************************
********************************************************/

/*********************************
*   Property System Functions    *
*********************************/

ReadInteriorInfo(fileName[])
{
	new
	    File:file_ptr,
	    buf[256],
	    tmp[64],
	    idx,
		uniqId;


	file_ptr = fopen(fileName, io_read);
	if (file_ptr)
	{
		while(fread(file_ptr, buf, 256 ) > 0)
		{
		    idx = 0;

     		idx = token_by_delim( buf, tmp, ' ', idx );
			if(idx == (-1)) continue;
			uniqId = strval( tmp );

			if( uniqId >= MAX_INTERIORS ) return 0;

			idx = token_by_delim(buf, tmp, ' ', idx+1);
		    if(idx == (-1)) continue;
		 	interiorInfo[uniqId][inIntID] = strval(tmp);

			idx = token_by_delim(buf, tmp, ' ', idx+1 );
		    if(idx == (-1)) continue;
			interiorInfo[uniqId][inExit_X] = floatstr( tmp );

			idx = token_by_delim( buf, tmp, ' ', idx+1 );
		    if(idx == (-1)) continue;
			interiorInfo[uniqId][inExit_Y] = floatstr( tmp );

			idx = token_by_delim( buf, tmp, ' ', idx+1);
		    if(idx == (-1)) continue;
			interiorInfo[uniqId][inExit_Z] = floatstr( tmp );

			idx = token_by_delim( buf, tmp, ' ', idx+1 );
		    if(idx == (-1)) continue;
			interiorInfo[uniqId][inExitA] = floatstr( tmp );

			idx = token_by_delim( buf, interiorInfo[uniqId][inName], ';', idx+1 );
		    if(idx == (-1)) continue;
		}
		fclose( file_ptr );
		return 1;
	}
	printf( "Could Not Read Interiors file ( %s )", fileName );
	return 0;
}

ReadPropertyFile( fileName[] )
{
	new  File:file_ptr,
	    tmp[128],
		buf[256],
		idx,
		Float:enX,
		Float:enY,
		Float:enZ,
		Float:enA,
		uniqIntId,
		p_type,
		pIcon;

	printf("Reading File: %s",fileName);

	file_ptr = fopen( fileName, io_read );

	if(!file_ptr )return 0;

 	while( fread( file_ptr, buf, 256 ) > 0)
	{
 	    idx = 0;

 	    idx = token_by_delim( buf, tmp, ',', idx );
		if(idx == (-1)) continue;
		pIcon = strval( tmp );

 	    idx = token_by_delim( buf, tmp, ',', idx+1 );
		if(idx == (-1)) continue;
		enX = floatstr( tmp );

  		idx = token_by_delim( buf, tmp, ',', idx+1 );
		if(idx == (-1)) continue;
		enY = floatstr( tmp );

		idx = token_by_delim( buf, tmp, ',', idx+1 );
		if(idx == (-1)) continue;
		enZ = floatstr( tmp );

 		idx = token_by_delim( buf, tmp, ',', idx+1 );
		if(idx == (-1)) continue;
		enA = floatstr( tmp );

		idx = token_by_delim( buf, tmp, ',', idx+1 );
		if(idx == (-1)) continue;
		uniqIntId = strval( tmp );

		idx = token_by_delim( buf, tmp, ';', idx+1 );
		if(idx == (-1)) continue;
		p_type = strval( tmp );

		CreateProperty( uniqIntId, pIcon, enX, enY, enZ, enA, p_type, interiorInfo[uniqIntId][inName] );
	}
	fclose( file_ptr );
	return 1;
}

PutPlayerInProperty(playerid, propId, propVW = 0)
{
	new Float:x, Float:y, Float:z, Float:a, intFileId;

    a = GetPropertyExit(propId, x, y, z);
	SetPlayerPos(playerid, x, y, z);
	SetPlayerFacingAngle(playerid, a);
	SetPlayerInterior(playerid, GetPropertyInteriorId(propId));
	SetPlayerVirtualWorld(playerid, (propVW==0) ? propId+PROP_VW:propVW);
	intFileId = GetPropertyInteriorFileId(propId);
	currentInt[playerid] = propId;

	if (propId == 56) SendClientMessage(playerid, -1, "Use seu veículo de inventário por: {00AA00}$10.000 {FFFFFF}pagos para {00BFFF}8-Track Stadium");

	switch (intFileId)
	{
	    case 32: 	SetPlayerShopName(playerid,"AMMUN1");
	    case 96: 	SetPlayerShopName(playerid,"AMMUN2");
	    case 122: 	SetPlayerShopName(playerid,"AMMUN3");
	    case 123: 	SetPlayerShopName(playerid,"AMMUN5");
	}
}

CreateProperty(uniqIntId, iconId, Float:entX, Float:entY, Float:entZ, Float:entA, p_type, name[]="", price=0)
{
	if ((unid + 1) < MAX_PROPERTIES)
	{
		new Id = CreatePickup( iconId ,23, entX, entY, entZ, -1);
		propPickups[Id] = unid;
		properties[unid][eEntX] 		= entX;
		properties[unid][eEntY] 		= entY;
		properties[unid][eEntZ] 		= entZ;
		properties[unid][eEntA] 		= entA;
		properties[unid][eUniqIntId] 	= uniqIntId;
		PropInfo  [unid][ePrice] 		= price;
		properties[unid][eType] 		= p_type;
		PropInfo[unid][eDoor]     		= CreateDynamicObject(2634, 2148.09399, 1633.38513, 835.75317,   0.00000, 0.00000, 180.36060, unid + PROP_VW);
        PropInfo[unid][eDoorOpen]   	= false;
        PropInfo[unid][eText]     		= CreateDynamic3DTextLabel("Fundos da empresa: $0", 0xFFFFFFF5, 2148.2170,1648.1301,835.3793, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, unid + PROP_VW);
		CreatePropertyeLasers(unid);
		format(properties[unid][ePname], 64, "%s", name);

		propTextInfo[unid] = Text3D:INVALID_3DTEXT_ID;

        switch (p_type)
		{
		    case TYPE_HOUSE: 		propTextInfo[unid] = CreateDynamic3DTextLabel("_", 0xFFFFFFF6, entX, entY, entZ + 0.75, 20.0);
		    case TYPE_BUSINESS: 	propTextInfo[unid] = CreateDynamic3DTextLabel("_", 0xFFFFFFF6, entX, entY, entZ + 0.75, 20.0);
		    case TYPE_BANK:			propTextInfo[unid] = CreateDynamic3DTextLabel("_", 0xFFFFFFF6, entX, entY, entZ + 0.75, 20.0);
		    case TYPE_COP:			propTextInfo[unid] = CreateDynamic3DTextLabel("_", 0xFFFFFFF6, entX, entY, entZ + 0.75, 20.0);
		}

		new Float:x, Float:y, Float:z;
        GetPropertyExit(unid, x, y, z);

        CreateDynamic3DTextLabel("Aperte a tecla {00CCFF}ENTER {FFFFFF}para sair",0xFFFFFFF6, x, y, z + 0.85, 10.0);

		return unid++;
	}
	else return -1;
}

atualizarPropText( id )
{
    new text_info[256];

	if ( !strcmp(PropInfo[id][eOwner], "Ninguém", true))
	{
	 	format(text_info,256,
	 	"{00FFFF}%s\n\
	 	{FFFFFF}Dono: {00FFFF}%s\n\
	 	{FFFFFF}Custo: {00AA00}$%s\n\
 		{FFFFFF}Use {00FFFF}/propriedade comprar {FFFFFF}para comprar",
 		GetPropertyName(id), PropInfo[id][eOwner], FormatGrana(PropInfo[id][ePrice]));

	} else {

	 	format(text_info,256,
	 	"{00FFFF}%s\n\
	 	{FFFFFF}Dono: {00FFFF}%s\n\
	 	{FFFFFF}Fundos: {00AA00}$%s\n\
 		{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",
 		GetPropertyName(id), PropInfo[id][eOwner], FormatGrana(PropInfo[id][eTill]));
	}
	UpdateDynamic3DTextLabelText(propTextInfo[id], 0xFFFFFFF6, text_info);

	format(text_info, sizeof text_info, "{FFFFFF}Fundos da empresa: {00AA00}$%s\n\n\
	{FFFFFF}Use /pegargrana para pegar uma bolsa de dinheiro", FormatGrana(PropInfo[id][eTill]));
	UpdateDynamic3DTextLabelText(PropInfo[id][eText], 0xFFFFFFF5, text_info);
}

stock listPropriedades(playerid, nick[] = "")
{
	new prop_string[128];
	new prop_select = 0 ;

	MEGAString [0] = EOS ;
	strcat(MEGAString, (strlen(nick) > 0 ? ("ID Nome da empresa\tFundos\tDespesas\tVencimento\n") : ("ID Nome da empresa\tDono\n")));
	for( new prop; prop != unid; prop++) {

	    if (strlen(nick) > 0) {
	        if ( !strcmp(PropInfo[prop][eOwner], nick, true)) {
	            if ( getdate() >= (PropInfo[prop][eDate] - 1) ) {
	                format(prop_string, sizeof (prop_string), "%02d  %s\t{00AA00}$%s\tLuz e Água {00AA00}$%s\t{FF0000}VENCIDO\n", prop, GetPropertyName( prop ), FormatGrana(PropInfo[prop][eTill]), FormatGrana(PropInfo[prop][eDespesas]));
	            } else {
	            	format(prop_string, sizeof (prop_string), "%02d  %s\t{00AA00}$%s\tLuz e Água {00AA00}$%s\t%d dias\n", prop, GetPropertyName( prop ), FormatGrana(PropInfo[prop][eTill]), FormatGrana(PropInfo[prop][eDespesas]), (PropInfo[prop][eDate] - 1) - getdate());
				}
				strcat(MEGAString, prop_string);
				SelectEmpresa[playerid][prop_select] = prop;
				prop_select ++;
			}
	    } else {
     		format(prop_string, sizeof (prop_string), "%02d  %s\t%s\n", prop, GetPropertyName( prop ), PropInfo[prop][eOwner]);
			strcat(MEGAString, prop_string);
			SelectEmpresa[playerid][prop_select] = prop;
			prop_select ++;
	    }
	}
	ShowPlayerDialog(playerid, 7224, DIALOG_STYLE_TABLIST_HEADERS, (strlen(nick) > 0 ?  ("Suas propriedades") : ("Localizar propriedades")), MEGAString, "Localizar", "Voltar");
}

stock loadProps()
{
	new prop_string[128];
	
	for (new prop; prop != unid; prop++)
	{
		mysql_format(mySQL_Server, prop_string, sizeof (prop_string), "SELECT * FROM `propriedades` WHERE `id` = '%d' LIMIT 1", prop);
		mysql_tquery(mySQL_Server, prop_string, "onLoadProperties", "d", prop);
	}
}

serverCallback: onLoadProperties(prop)
{
	new prop_read[9][25];
	new prop_string[228];

	cache_get_value_name(0, "prop_info", prop_string);
	split(prop_string, prop_read, '|');

	format(PropInfo[prop][eOwner], MAX_PLAYER_NAME, prop_read[0]);
	PropInfo[prop][ePrice] = strval(prop_read[1]);
	PropInfo[prop][bizzType] = strval(prop_read[2]);
	PropInfo[prop][eTill] = strval(prop_read[3]);
	PropInfo[prop][eDate] = strval(prop_read[4]);
	PropInfo[prop][eLock] = strval(prop_read[5]);
	PropInfo[prop][eDespesas] = strval(prop_read[6]);
	PropInfo[prop][eRobbed] = strval(prop_read[7]);
	PropInfo[prop][propType] = strval(prop_read[8]);

	if (strlen(PropInfo[prop][eOwner]) < 3) {
      	format(PropInfo[prop][eOwner], MAX_PLAYER_NAME, "Ninguém");
 	}

  	if (PropInfo[prop][ePrice] < 1) PropInfo[prop][ePrice] = 4500000;

    atualizarPropText(prop);

   	if ((PropInfo[prop][eDate] - getdate()) > 100)
	{
	    PropInfo[prop][eDate] = getdate() + 5;
	    savePropertie(prop);
	}
}

stock saveProps() {
	for ( new prop; prop != unid; prop++ ) {
        savePropertie(prop);
	}
}

stock CheckLimitProps(playerid)
{
	if (PlayerInfo[playerid][pVIP] < 2 && CountProperties(playerid) >= 1) return false;

	if (PlayerInfo[playerid][pVIP] < 6 && CountProperties(playerid) >= 2) return false;

	if (PlayerInfo[playerid][pVIP] < 7 && CountProperties(playerid) >= 3) return false;

	if (CountProperties(playerid) > 4)  return false;

	return 1;
}

stock savePropertie(prop)
{
	new prop_query[228];

	mysql_format(mySQL_Server, prop_query, sizeof (prop_query), "UPDATE propriedades SET `prop_info` = '%s|%d|%d|%d|%d|%d|%d|%d|%d' WHERE `id` = '%d'", PropInfo[prop][eOwner],
	PropInfo[prop][ePrice], PropInfo[prop][bizzType], PropInfo[prop][eTill], PropInfo[prop][eDate], PropInfo[prop][eLock], PropInfo[prop][eDespesas],PropInfo[prop][eRobbed], PropInfo[prop][propType], prop);

	mysql_tquery(mySQL_Server, prop_query);
}

LoadProperties()
{
	if (properties[0][eType] != TYPE_EMPTY)
	    UnloadProperties();

	unid = 0;
	
   	for (new i = 0; i < MAX_PROPERTIES; i++)
   	    properties[i][eType] = TYPE_EMPTY;

	ReadInteriorInfo("ArquivosBPS/Props/Empresas/interiors.txt");

	for(new i = 0; i < MAX_TYPES; i++)
   		ReadPropertyFile(propFile[i]);

	loadProps();
	return unid;
}

UnloadProperties()
{
	new
	    p;
	for( new i = 0; i < MAX_PROPERTIES; i++ ){
		if( propPickups[i] != -1 ){
			DestroyPickup( i );
			p = propPickups[i];
			propPickups[i] = -1;
			properties[p][eInterior] = -1;
			properties[p][eType] = TYPE_EMPTY;
			PropInfo  [p][ePrice] = 0;
			properties[p][ePname][0] = '\0';
		}
	}
}

CMD:propvdono(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");
	
	new string[128], idProp, namePlayer[MAX_PLAYER_NAME];
	if (sscanf(params, "ds[24]", idProp, namePlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /propvdono (id da propriedade) (nome do jogador)");

    SetPropertyOwner(idProp, namePlayer);

	format(string, sizeof string, "AdmCmd: O %s, %s setou a propriedade %s ({00BFFF}%d {FFFFFF})para {00FFFF}%s", GetAdminCargo(playerid), PlayerName[playerid], GetPropertyName(idProp), idProp, namePlayer);
	SendClientMessageToAll(-1, string);

	atualizarPropText(idProp);
	savePropertie(idProp);
	
	// Logs
	format(string, sizeof(string), "(Prop): %s setou a propriedade %d para o jogador %s", PlayerName[playerid], idProp, namePlayer);
	server_log("propriedades", string);

	return true;
}


CMD:propriedade(playerid, params[])
{
	if (isnull(params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /propriedade (nome | lista abaixo)");
	    return SendClientMessage(playerid, -1, "Nomes disponíveis: Ajuda | Ajuda | Comprar | Vender | RetirarDinheiro | Localizar | Abrir");
	}

	new
	    string[256],
		id,
		Float:x,
		Float:y,
		Float:z
	;

	if (lastPickup[playerid] != -1 || properties[lastPickup[playerid]][eType] > 0)
	{
	   	id = propPickups[lastPickup[playerid]];

		GetPropertyEntrance( id, x, y, z );
	}

	if (!strcmp(params, "ajuda", true)) {
	    SendClientMessage(playerid, -1, " ");
		SendClientMessage(playerid, -1, "Comandos que podem ser utilizados:");
		SendClientMessage(playerid, -1, "/propriedade ajuda | /propriedade comprar | /propriedade vender | /propriedade localizar");
        SendClientMessage(playerid, -1, "/propriedade abrir | /propriedade fechar | /propriedade retirardinheiro | /propriedade entrada");
	}
	else if (!strcmp(params, "comprar", true))
	{
	 	if(IsPlayerInRangeOfPoint(playerid, 3.0, x, y, z))
		{
			if (IsPropertyOwner(id)) return SendClientMessage( playerid, -1, "Esta propriedade já tem dono !" );

			if (GetPlayerMoney(playerid) < PropInfo[id][ePrice] ) {
			    format(string, sizeof string, "Você não tem {00AA00}$%s{FFFFFF} para comprar!", FormatGrana(PropInfo[id][ePrice]));
				return SendClientMessage( playerid, -1, string );
			}

			if (PlayerInfo[playerid][pVIP] < 2 && CountProperties(playerid) >= 1) return SendClientMessage(playerid, -1, "Apenas jogadores SÓCIO podem ter mais de uma empresa.");

			if (PlayerInfo[playerid][pVIP] < 6 && CountProperties(playerid) >= 2) return SendClientMessage(playerid, -1, "Apenas jogadores SÓCIO-GOLD podem ter mais de duas empresa.");

			if (PlayerInfo[playerid][pVIP] < 7 && CountProperties(playerid) >= 3) return SendClientMessage(playerid, -1, "Apenas jogadores SÓCIO-PLATINA+ podem ter mais de três empresa.");

			if (CountProperties(playerid) > 4) {
			    return SendClientMessage( playerid, -1, "Você pode ter no máximo {00AA00}4{FFFFFF} propriedades." );
			}

			GivePlayerMoney(playerid, - PropInfo[id][ePrice]);

            SetPropertyOwner( id, PlayerName[playerid] );
	   		PutPlayerInProperty( playerid, id );

	   		format(string, sizeof string, "Você comprou a propriedade {00FFFF}%s {FFFFFF}por {00AA00}$%s{FFFFFF}, use /propriedade ajuda!", GetPropertyName( id ), FormatGrana(PropInfo[id][ePrice]));
	 	   	SendClientMessage( playerid, -1, string);
			format(string, sizeof string, "Caso você queira vende-la novamente, ela valerá {FF0000}$%s{FFFFFF}!", FormatGrana(PropInfo[id][ePrice]/2));
	 	   	SendClientMessage( playerid, -1, string);
	 	   	SendClientMessage( playerid, -1, "Pague corretamente as despesas da propriedade, caso contrario ela será {FF0000}vendida{FFFFFF}!");
	 	   	format(string, sizeof string, "~b~~h~~h~%s~n~~g~comprada, Parabens!", GetPropertyName( id ));
	 	   	GameTextForPlayer(playerid, string, 5000, 3);
            atualizarPropText( id );
            savePropertie( id );
            // Logs
			format(string, sizeof(string), "%s comprou a propriedade %d", PlayerName[playerid], id);
			server_log("propriedades", string);
	  	   	return 1;
		}
		return SendClientMessage(playerid, -1, "Você não está perto de nenhuma propriedade !");
	}

	else if ( !strcmp(params, "vender", true) ) {

	 	if( IsPlayerInRangeOfPoint( playerid, 3.0, x, y, z )){

			if (!IsPlayerOwnerPropertie(playerid, id ) && PlayerInfo[playerid][pAdmin] < 3000) {
				return SendClientMessage( playerid, -1, "Você não é dono dessa propriedade !" );
			}

			if ( !IsPropertyOwner( id ) ) {
				return SendClientMessage( playerid, -1, "Esta propriedade não tem dono !" );
			}

			format(string, sizeof string, "Você vendeu a propriedade {00FFFF}%s {FFFFFF}por {00AA00}$%s{FFFFFF}!", GetPropertyName( id ), FormatGrana(PropInfo[id][ePrice]/2));
 			SendClientMessage( playerid, -1, string);
			GivePlayerMoney(playerid, PropInfo[id][ePrice] / 2);

            SetPropertyOwner( id, "Ninguém" );

	 	   	atualizarPropText( id );
	 	   	savePropertie( id );
            // Logs
			format(string, sizeof(string), "%s vendeu a propriedade %d", PlayerName[playerid], id );
			server_log("propriedades", string);
	  	   	return 1;
		}
		return SendClientMessage(playerid, -1, "Você não está perto de nenhuma propriedade !");
	}
	else if ( !strcmp(params, "abrir", true) ) {

	 	if( IsPlayerInRangeOfPoint( playerid, 3.0, x, y, z )){

			if (!IsPlayerOwnerPropertie(playerid, id ) && PlayerInfo[playerid][pAdmin] < 3000) {
				return SendClientMessage( playerid, -1, "Você não é dono dessa propriedade !" );
			}
			if ( !PropInfo[id][eLock] ) {
				return SendClientMessage( playerid, -1, "A porta dessa propriedade já está aberta !" );
			}

			PropInfo[id][eLock] = 0;

			format(string, sizeof string, "Você abriu as portas da propriedade {00FFFF}%s{FFFFFF}!", GetPropertyName( id ));
	 	   	SendClientMessage( playerid, -1, string);
	 	   	savePropertie( id );
	  	   	return 1;
		}
		return SendClientMessage(playerid, -1, "Você não está perto de nenhuma propriedade !");
	}
	/*else if ( !strcmp(params, "fechar", true) ) {

	 	if( IsPlayerInRangeOfPoint( playerid, 3.0, x, y, z )){

			if (!IsPlayerOwnerPropertie(playerid, id ) && PlayerInfo[playerid][pAdmin] < 3000) {
				return SendClientMessage( playerid, -1, "Você não é dono dessa propriedade !" );
			}
			if ( PropInfo[id][eLock] ) {
				return SendClientMessage( playerid, -1, "A porta dessa propriedade já está fechada !" );
			}

			PropInfo[id][eLock] = 1;

			format(string, sizeof string, "Você fechou as portas da propriedade {00FFFF}%s{FFFFFF}!", GetPropertyName( id ));
	 	   	SendClientMessage( playerid, -1, string);
	 	   	savePropertie( id );
	  	   	return 1;
		}
		return SendClientMessage(playerid, -1, "Você não está perto de nenhuma propriedade !");
	}*/
	else if ( !strcmp(params, "RetirarDinheiro", true) ) {

		new propid = GetPlayerCofreProp( playerid );

		if (propid == -1) {
			return SendClientMessage(playerid, COLOR_LIGHTRED, "* Você não está no cofre de uma propriedade sua !");
		}

		if (!IsPlayerOwnerPropertie(playerid, propid ) ) {
			return SendClientMessage( playerid, -1, "Você não é dono dessa propriedade !" );
		}

		if ( PropInfo[propid][eTill] < 1) {
			return SendClientMessage( playerid, -1, "A propriedade está sem dinheiro para retirar !" );
		}

		GivePlayerMoney(playerid, PropInfo[propid][eTill]);

		format(string, sizeof string, "Você retirou {00AA00}$%s {FFFFFF}da propriedade {00FFFF}%s{FFFFFF}!", FormatGrana(PropInfo[propid][eTill]), GetPropertyName( propid ));
	   	SendClientMessage( playerid, -1, string);

	   	PropInfo[propid][eTill] = 0;
	   	atualizarPropText( propid );
	   	savePropertie( propid );
	}

	else if ( !strcmp(params, "localizar", true)) {
	    listPropriedades(playerid, PlayerName[playerid]);
	    SetPVarInt(playerid, "varTipoGps", 0);
	}
	else {
	    SendClientMessage(playerid, COLOR_WHITE, "Nomes: Ajuda | Comprar | Vender | RetirarDinheiro | Localizar | Entrada | Abrir | Fechar");
	}

	return 1;
}

CMD:proptype(playerid, params[])
{
    new string[128], idProp, bPropType;
	if (sscanf(params, "dd", idProp, bPropType)) return SendClientMessage(playerid, -1, "Modo de uso: /proptype (id da propriedade) (id do type)");

    if (idProp < 0 || idProp >= unid) return SendClientMessage(playerid, -1, "Esta propriedade não existe!");
    
    format(string, sizeof string, "Você mudou o type da propriedade {00AA00}%s {FFFFFF}para {00FFFF}%d{FFFFFF}.", GetPropertyName(idProp), bPropType);
 	SendClientMessage(playerid, -1, string);

	PropInfo[idProp][bizzType] = bPropType;
	savePropertie(idProp);

	return 1;
}

CMD:irprop(playerid, params[]) {

	if (PlayerInfo[playerid][pAdmin] < 5) {
	    return SendClientMessage(playerid, -1, "Você não está autorizado a usar este comando!");
	}

	if (isnull(params)) {
	    return SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /irprop [id]");
	}
	new id = strval(params);

	if (id < 0 || id >= unid) {
	    return SendClientMessage(playerid, -1, "Esta propriedade não existe!");
	}
	new Float:x, Float:y, Float:z;

	GetPropertyEntrance( id, x, y, z);
	SetPlayerPos(playerid, x, y, z);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);

	new string[95];
	format(string, sizeof string, "Você foi até a propriedade {00FFFF}%s{FFFFFF}!", GetPropertyName( id ));
  	SendClientMessage( playerid, -1, string);
	return 1;
}

CMD:trazerprop(playerid, params[])
{
	if (PlayerInfo[playerid][pAdmin] < 3000) return SendClientMessage(playerid, -1, "Você não está autorizado a usar este comando.");

	if (isnull(params)) return SendClientMessage(playerid, -1, "Modo de uso: /trazerprop (id da propriedade)");

	new id = strval(params);

	if (id < 0 || id >= unid) return SendClientMessage(playerid, -1, "Esta propriedade não existe!");

	new Float:pos[3];
	GetPlayerPos(playerid, pos[0], pos[1], pos[2]);

	properties[id][eEntX] = pos[0];
	properties[id][eEntY] = pos[1];
	properties[id][eEntZ] = pos[2];

	atualizarPropText(id);
  	savePropertie(id);

	new string[95];
	format(string, sizeof string, "Você trouxe a propriedade {00FFFF}%s{FFFFFF}!", GetPropertyName(id));
  	SendClientMessage(playerid, -1, string);

	return true;
}

/********************************************************
********************************************************/

public OnPlayerPickUpPickup(playerid, pickupid)
{
	lastPickup[playerid] = pickupid;
	#if defined prop_OnPlayerPickUpPickup
	    return prop_OnPlayerPickUpPickup(playerid, pickupid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerPickUpPickup
	#undef OnPlayerPickUpPickup
#else
	#define _ALS_OnPlayerPickUpPickup
#endif
#define OnPlayerPickUpPickup prop_OnPlayerPickUpPickup
#if defined prop_OnPlayerPickUpPickup
	forward prop_OnPlayerPickUpPickup(playerid, pickupid);
#endif

//----------------------------------------------------------
// Tokenise by a delimiter
// Return string and index of the end determined by the
// provided delimiter in delim

stock token_by_delim(const string[], return_str[], delim, start_index)
{
	new x=0;
	while(string[start_index] != EOS && string[start_index] != delim)
	{
	    return_str[x] = string[start_index];
	    x++;
	    start_index++;
	}
	return_str[x] = EOS;
	if(string[start_index] == EOS) start_index = (-1);
	return start_index;
}
