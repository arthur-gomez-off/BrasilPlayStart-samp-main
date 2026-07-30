/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Project City
                              ® 2012 - 2016
                             Módulo: Concessionária
						 ==========================

\**--------------------------------------------------------------------------**/

#define   		MAX_PLAYER_CARROS  			(5)
#define         VEHICLES_IMPOSTOS           130

enum ConceEnum
{
    ConceModel,
	Float:ConceX,
	Float:ConceY,
	Float:ConceZ,
	Float:ConceA,
	ConceValue,
	ConceNivel,
	ConceID,
	Text3D:ConceText,
};
enum pConceEnum {
	conce_valid,
	conce_vid,
	conce_model,
	conce_preco,
	conce_gasolina,
	conce_estacionado,
	conce_seguro,
	conce_date,
	conce_despesas,
	conce_placa[25],
	conce_textol[55],
	Float:conce_pos[4],
	Float:conce_health,
	conce_alarme,
	conce_color[2],
	conce_tune[15],
}

new PlayerConce[MAX_PLAYERS][MAX_PLAYER_CARROS][pConceEnum];
new SelectCarros[MAX_PLAYERS][MAX_PLAYER_CARROS];

stock const CarrosConce[][ConceEnum] = {

/* -----------------------------------------------------------------------------------
	Posicoes X,    Y,     Z                      	Preço		Nivel
------------------------------------------------------------------------------------*/
//		Veículos antigos

{458, 2100.7659, 1398.2219, 10.7149, 179.9433,      380000,			1},     // Solair
{404, 2103.9221, 1398.0724, 10.5528, 179.7357,		400000,			1}, 	// Perrenial
{542, 2107.1726, 1397.9839, 10.5647, 180.7978, 		450000,			1},		// Clover
{475, 2110.4480, 1398.3063, 10.6852, 179.2074,		500000,			1}, 	// Sabre
{549, 2113.3955, 1398.2926, 10.5164, 179.8240, 		600000,			2},		// Tampa
{419, 2116.7278, 1397.9645, 10.6154, 177.6052, 		600000,			2},		// Esperanto
{518, 2119.8831, 1398.2247, 10.5184, 178.4085, 		600000,   	 	2},		// Buccaneer
{600, 2123.1663, 1398.0103, 10.5555, 178.7384, 		620000,			2},     // Picador
{546, 2100.7769, 1409.0353, 10.5834, 359.8293, 		700000,   	 	2},     // Intruder
{551, 2104.0432, 1409.1400, 10.5572, 358.7938, 		700000,   	 	2},     // Merit
{467, 2107.1790, 1409.0186, 10.5466, 357.3871, 		800000,    		3},     // Glendale
{466, 2110.4038, 1409.5569, 10.6552, 358.2449, 		800000,			3},     // Oceanic
{439, 2113.6177, 1408.7955, 10.5555, 359.6653, 		900000,			3},     // Stallion
{555, 2116.7542, 1408.6930, 10.8079, 359.4096, 		950000,			3},     // Windsor

//		Veículos Lowriders

{575, 2793.1421, -2015.4592, 13.1599, 90.6564, 		1000000,		4},     // Broadway
{534, 2792.9849, -2023.2671, 13.2884, 89.3896, 		1100000,		4},     // Remington
{567, 2793.1990, -2027.8062, 13.4366, 90.1464, 		1200000,		4},     // Savanna
{576, 2784.0320, -2025.8546, 13.1711, 359.5783, 	1200000,		4},     // Tornado
{412, 2778.7756, -2025.4181, 13.3931, 358.5348, 	1200000,		4},     // Voodoo
{535, 2792.8066, -2010.8942, 13.2929, 89.8468, 		1500000,		4},     // Slamvan

//		Veículos Comuns

{496, 563.4955, -1291.7169, 17.3412, 0.0557, 		1200000,   		5},     // Blista Compact
{540, 559.5847, -1291.5670, 17.0282, 359.4653, 		1230000,    	5},     // Vincent
{445, 555.2963, -1291.2805, 17.1240, 0.0565, 		1280000,   		5},     // Admiral
{436, 551.3427, -1291.7578, 16.8735, 2.5284,        1300000,   		5},     // Previon
{426, 547.1512, -1291.1670, 17.0435, 0.4396,        1320000,   		5},     // Premier
{527, 542.6901, -1291.0326, 17.1245, 359.4103, 		1400000,    	5},     // Cadrona
{526, 538.3904, -1291.3256, 16.9860, 358.0856, 		1500000,   		5},     // Fortune
{550, 534.3075, -1291.4918, 16.9704, 1.1371, 		1600000,    	5},     // Sunrise
{422, 529.9590, -1291.3453, 17.1182, 359.8897, 		2000000,    	6},     // Bobcat
{543, 525.8326, -1291.2067, 17.1212, 359.8129, 		2500000,    	6},     // Sadler
{554, 521.3904, -1291.3840, 17.0456, 359.0502, 		2700000,    	6},     // Yosemite

//		Veículos Raros

{477, -1944.5189, 271.8423, 35.2197, 91.4775, 		15000000,   	8},     // ZR-350
{506, -1944.2797, 267.6606, 35.1830, 89.9079, 		40000000, 	 	9},     // Super GT
{415, -1944.5481, 262.6183, 35.8406, 90.0162, 		40000000, 	 	9},     // Cheetah
{587, -1949.0083, 255.7704, 35.3655, 1.0391, 		15000000,		8},     // Euros
{480, -1953.2994, 255.2253, 35.4306, 0.0396, 		15000000,		8},     // Comet
{411, -1952.9633, 302.3289, 35.3006, 90.0861,		50000000,		10},    // Infernus
{451, -1952.7002, 298.1731, 35.1722, 90.0970, 		50000000,  		10},    // Turismo
{541, -1952.6168, 294.1173, 35.2432, 87.7470, 		50000000,		10},    // Bullet
{560, -1952.5569, 300.7938, 40.7519, 90.0058, 		30000000,		8},     // Sultan
{559, -1952.4966, 296.9530, 40.7046, 90.0822, 		30000000,		8},     // Jester
{562, -1952.5229, 292.6486, 40.7049, 90.0415, 		30000000,  		8},     // Elegy
{558, -1944.8705, 271.7657, 40.8223, 89.8842, 		28000000,		8},     // Uranus
{561, -1945.3975, 266.9124, 40.8052, 89.8527, 		28000000,		8},     // Stratum
{565, -1944.7286, 261.8693, 40.7528, 89.8919, 		26000000,		8},     // Flash
{500, -1951.3040, 255.6534, 41.4028, 357.1226, 		35000000,		9},		// Huntley
{495, -1955.6171, 256.4042, 40.9426, 359.9280, 		35000000,		9},		// Sandking

//		Motos

{461, 2052.5403, -1903.1292, 13.1311, 180.1508,		35000000,		7},     // PCJ-600
{462, 2055.9663, -1902.9272, 13.1438, 180.2716, 	14000000,		1},     // Faggio
{463, 2059.3679, -1903.0912, 13.0856, 179.2848, 	30000000,		4},     // Freeway
{468, 2062.4329, -1902.8633, 13.2135, 178.2903, 	30000000,		5},     // Sanchez
{471, 2065.6621, -1902.6117, 13.0275, 178.8957, 	18000000,		2},     // Quadbike
{586, 2068.8547, -1902.8824, 13.0659, 181.7116, 	25000000,		2},     // Wayfarer
{581, 2068.5535, -1920.4275, 13.1407, 358.7596, 	35000000,		7},     // BF-400
{521, 2065.3369, -1920.4176, 13.1157, 358.3766, 	35000000,		7},     // FCR-900
{522, 2062.2524, -1920.5125, 13.1150, 358.8589, 	47000000,		8},     // NRG-500

//		Helicopteros

{487, 1961.1685, -2649.6619, 13.7236, 177.3681, 	3000000,		15},	// Maverick
{469, 1951.9694, -2650.5269, 13.5577, 176.5612, 	5000000,		20},	// Sparrow
{447, 1943.5647, -2650.9128, 13.5585, 178.9068, 	10000000,		25},	// Leviathan

//		Barcos

{454, 946.4114, -1933.0040, 0.1824, 98.4674, 		400000000, 		7},
{453, 952.7479, -1945.1925, -0.2818, 95.8043, 		250000000, 		7},
{446, 955.2260, -1956.3900, -0.4926, 88.6910, 		200000000, 		7},
{452, 960.5487, -1966.9545, -0.5179, 90.5287, 		150000000, 		7},

//		Bicicletas

{481, 2285.1675, -2025.2148, 13.0584, 87.7247, 		1500000,     	1},
{509, 2285.2229, -2028.2300, 13.0585, 89.8092, 		1800000,     	1},
{510, 2285.3145, -2031.0200, 13.1387, 91.5225, 		1300000,    	1},

//		Aviões

{519, 1907.7467, -2263.4807, 14.4664, 267.8832,		500000000,		40},    // Shamal
{593, 1905.4946, -2283.1785, 13.9764, 266.9393,		150000000,		30},    // Dodo
{512, 1905.2129, -2296.5698, 14.0808, 264.9257,		150000000,		30},	// Cropduster
{511, 1904.9795, -2314.7234, 14.9199, 267.3584,		250000000,		35}    // Beagle
// Caminhão
//{578, 2523.1475, -2074.1450, 14.1714, 179.5641,		650000,		15}
};

stock loadCarrosConce()
{
	for(new x; x != sizeof CarrosConce; x++)
	{
	    CarrosConce[x][ConceID] = AddStaticVehicleEx(CarrosConce[x][ConceModel], CarrosConce[x][ConceX], CarrosConce[x][ConceY], CarrosConce[x][ConceZ], CarrosConce[x][ConceA], -1, -1, -1);

		CarrosConce[x][ConceModel] = CarrosConce[x][ConceModel];
		CarrosConce[x][ConceX] = CarrosConce[x][ConceX];
		CarrosConce[x][ConceY] = CarrosConce[x][ConceY];
		CarrosConce[x][ConceZ] = CarrosConce[x][ConceZ];
		CarrosConce[x][ConceA] = CarrosConce[x][ConceA];
		CarrosConce[x][ConceValue]  = CarrosConce[x][ConceValue];
		CarrosConce[x][ConceNivel]  = CarrosConce[x][ConceNivel];

		new string_conce[148];
		format(string_conce, sizeof (string_conce),
		"{00FFFF}%s\n\
		{FFFFFF}Custo: {00AA00}$%s\n\
		{FFFFFF}Nível necessário: {00AA00}%d\n\n\
		{FFFFFF}Use {00FFFF}/veiculo comprar {FFFFFF}para comprar", getVehicleName(CarrosConce[x][ConceID]), FormatGrana(CarrosConce[x][ConceValue]), CarrosConce[x][ConceNivel]);
		CarrosConce[x][ConceText] = CreateDynamic3DTextLabel(string_conce, 0xFFFFFFF6, 0.0, 0.0, 0.8, 10.0, INVALID_PLAYER_ID, CarrosConce[x][ConceID], 0, 0, 0, -1, 10.0);
	}
	return sizeof CarrosConce;
}

stock GetVehicleModelLevel(modelid) {

	for(new x; x != sizeof CarrosConce; x++){

		if (CarrosConce[x][ConceModel] == modelid) {
		    return CarrosConce[x][ConceNivel];
		}
	}
	return 5;
}

serverCallback: restoreCar(carid){

	CarrosConce[carid][ConceID] = CreateVehicle(CarrosConce[carid][ConceModel], CarrosConce[carid][ConceX], CarrosConce[carid][ConceY], CarrosConce[carid][ConceZ], CarrosConce[carid][ConceA], -1, -1, -1);

	new string_conce[148];
	format(string_conce, sizeof (string_conce),
	"{00FFFF}%s\n\
	{FFFFFF}Custo: {00AA00}$%s\n\
	{FFFFFF}Nível necessário: {00AA00}%d\n\n\
	{FFFFFF}Use {00FFFF}/veiculo comprar {FFFFFF}para comprar", getVehicleName(CarrosConce[carid][ConceID]), FormatGrana(CarrosConce[carid][ConceValue]), CarrosConce[carid][ConceNivel]);
	CarrosConce[carid][ConceText] = CreateDynamic3DTextLabel(string_conce, 0xFFFFFFF6, 0.0, 0.0, 0.8, 10.0, INVALID_PLAYER_ID, CarrosConce[carid][ConceID], 0, 0, 0, -1, 10.0);

	UnLockCar(CarrosConce[carid][ConceID]);
}

stock checkCarsPositions() {

	for(new x; x != sizeof CarrosConce; x++) {
		if (CarrosConce[x][ConceID] != INVALID_VEHICLE_ID && GetVehicleDistanceFromPoint(CarrosConce[x][ConceID], CarrosConce[x][ConceX], CarrosConce[x][ConceY], CarrosConce[x][ConceZ]) > 3.0)  {
  			SetVehicleToRespawn(CarrosConce[x][ConceID]);
		}
	}
}

stock CountPlayerCarros(playerid)
{
	new count;
	
	for(new carro; carro < MAX_PLAYER_CARROS; carro++)
	{
	    if (PlayerConce[playerid][carro][conce_valid])
	        count ++;
	}
	return count;
}

stock IsPlayerOwnerCarro(playerid, vehicleid) {

	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {
	    if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehicleid) {
	        return 1;
		}
	}
	return 0;
}

stock IsPlayerOwnerPlate(playerid, numberplate[]) {

	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {
	    if (PlayerConce[playerid][carro][conce_valid] and !strcmp(PlayerConce[playerid][carro][conce_placa], numberplate, true)) {
	        return 1;
		}
	}
	return 0;
}

stock GivePlayerCar(playerid, model, preco, vehid)
{
	if (vehid == INVALID_VEHICLE_ID) return false;

	for(new carro; carro < MAX_PLAYER_CARROS; carro++)
	{
	    if (!PlayerConce[playerid][carro][conce_valid])
		{
	        PlayerConce[playerid][carro][conce_vid]      								= vehid;
			PlayerConce[playerid][carro][conce_valid]  	 								= 1;
			PlayerConce[playerid][carro][conce_model]  	 								= model;
			PlayerConce[playerid][carro][conce_health] 	 								= 1000.0;
			PlayerConce[playerid][carro][conce_color][0] 								= -1;
			PlayerConce[playerid][carro][conce_color][1] 								= -1;
			PlayerConce[playerid][carro][conce_preco]    								= preco;
			PlayerConce[playerid][carro][conce_estacionado] 							= 0;
			PlayerConce[playerid][carro][conce_seguro] 									= 0;
			PlayerConce[playerid][carro][conce_alarme] 									= 0;
			PlayerConce[playerid][carro][conce_date]      							 	= getdate() + 60;
			PlayerConce[playerid][carro][conce_despesas]    							= 0;
			PlayerConce[playerid][carro][conce_gasolina] 								= 50;
			VehicleInfo[PlayerConce[playerid][carro][conce_vid]][vehicleCombustivel] 	= 100;
			for(new component; component != 14; component++) {
		    	PlayerConce[playerid][carro][conce_tune][component] 					= 0;
			}
			format(PlayerConce[playerid][carro][conce_placa], 25, GetNumberPlaceRandom());
			format(PlayerConce[playerid][carro][conce_textol], 25, " ");
			PlayerConce[playerid][carro][conce_tune][14] = -1;
			SetVehicleHealth(PlayerConce[playerid][carro][conce_vid], 1000.0);
			ligarCarro(PlayerConce[playerid][carro][conce_vid]);

			saveVeiculo(playerid, carro);
			saveVehicleTunningReset(playerid, carro);
			
			SetVehicleNumberPlate(vehid, PlayerConce[playerid][carro][conce_placa]);
			
			registerVehiclePlate(vehid, PlayerName[playerid]);
			return carro;
		}
	}
	return -1;
}

stock SellPlayerCar(playerid, giveid, slotid)
{
	for( new carro; carro < MAX_PLAYER_CARROS; carro++)
	{
		if (!PlayerConce[giveid][carro][conce_valid])
		{
	        PlayerConce[giveid][carro][conce_vid] = PlayerConce[playerid][slotid][conce_vid];
			PlayerConce[giveid][carro][conce_valid] = 1;
			PlayerConce[giveid][carro][conce_model] = PlayerConce[playerid][slotid][conce_model];
			PlayerConce[giveid][carro][conce_health] = PlayerConce[playerid][slotid][conce_health];
			PlayerConce[giveid][carro][conce_color][0] = PlayerConce[playerid][slotid][conce_color][0];
			PlayerConce[giveid][carro][conce_color][1] = PlayerConce[playerid][slotid][conce_color][1];
			PlayerConce[giveid][carro][conce_preco] = PlayerConce[playerid][slotid][conce_preco];
			PlayerConce[giveid][carro][conce_estacionado] = PlayerConce[playerid][slotid][conce_estacionado];
			PlayerConce[giveid][carro][conce_seguro] = PlayerConce[playerid][slotid][conce_seguro];
			PlayerConce[giveid][carro][conce_alarme] = PlayerConce[playerid][slotid][conce_alarme];
			PlayerConce[giveid][carro][conce_date] = PlayerConce[playerid][slotid][conce_date];
			PlayerConce[giveid][carro][conce_despesas] = PlayerConce[playerid][slotid][conce_despesas];
			PlayerConce[giveid][carro][conce_gasolina] = PlayerConce[playerid][slotid][conce_gasolina];
			for(new component; component != 14; component++) {
		    	PlayerConce[giveid][carro][conce_tune][component] = PlayerConce[playerid][slotid][conce_tune][component];
			}
			format(PlayerConce[giveid][carro][conce_placa], 25, PlayerConce[playerid][slotid][conce_placa]);
			format(PlayerConce[giveid][carro][conce_textol], 25, PlayerConce[playerid][slotid][conce_textol]);
			PlayerConce[giveid][carro][conce_tune][14] = PlayerConce[playerid][slotid][conce_tune][14];

			saveVeiculo(giveid, carro);
			saveVehicleTunning(giveid, carro);
			UpdateVehiclePlateInfo(PlayerConce[giveid][carro][conce_placa], PlayerName[giveid]);
			
			PlayerConce[playerid][slotid][conce_valid] = 0;
			PlayerConce[playerid][slotid][conce_vid] = INVALID_VEHICLE_ID;
			
			saveVeiculo(playerid, slotid);
			saveVehicleTunningReset(playerid, slotid);
			
			return carro;
		}
	}
	return 0;
}

stock SpawnCarros(playerid) {
	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {
	    if (PlayerConce[playerid][carro][conce_valid]) {
	        SpawnCarro(playerid, carro);
		}
	}
}

stock DestroyCarros(playerid) {
	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {
	    if (PlayerConce[playerid][carro][conce_valid]) {
	        textDestroyVehicle(PlayerConce[playerid][carro][conce_vid]);
	        PlayerConce[playerid][carro][conce_vid] = INVALID_VEHICLE_ID;
		}
	}
}

stock SpawnCarro(playerid, carro)
{
	PlayerConce[playerid][carro][conce_vid] = CreateVehicle(PlayerConce[playerid][carro][conce_model],
	PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1],PlayerConce[playerid][carro][conce_pos][2],
	PlayerConce[playerid][carro][conce_pos][3],PlayerConce[playerid][carro][conce_color][0],PlayerConce[playerid][carro][conce_color][1], -1);
	SetVehicleHealth(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_health]);
	VehicleInfo[PlayerConce[playerid][carro][conce_vid]][vehicleCombustivel] = PlayerConce[playerid][carro][conce_gasolina];
	LockCar(PlayerConce[playerid][carro][conce_vid]);
	
	if (strlen(PlayerConce[playerid][carro][conce_placa]) < 5) {
	    format(PlayerConce[playerid][carro][conce_placa], 25, GetNumberPlaceRandom());
	    SetVehicleNumberPlate(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_placa]);
	    registerVehiclePlate(PlayerConce[playerid][carro][conce_vid], PlayerName[playerid]);
	} else {
		SetVehicleNumberPlate(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_placa]);
	}
	
	if (!IsABike(PlayerConce[playerid][carro][conce_vid]) ) {
		desligarCarro(PlayerConce[playerid][carro][conce_vid]);
	} else {
	    ligarCarro(PlayerConce[playerid][carro][conce_vid]);
	}

	setVehicleTunning(playerid, carro);

	if (getdate() > PlayerConce[playerid][carro][conce_date])
	{
	    new string_conce[200];
	    format(string_conce, sizeof (string_conce), "Seu carro {00FFFF}%s {FFFFFF}foi vendido, pois você não pagou as {FF0000}despesas {FFFFFF}dele!", getVehicleName(PlayerConce[playerid][carro][conce_vid]));
		SendClientMessage(playerid, -1, string_conce);
		resetSlotCarro(playerid, carro);
	}
}

stock setVehicleTunning(playerid, carro) {
	new vehicleid = PlayerConce[playerid][carro][conce_vid];
	for(new component; component != 14; component++) {
    	if ( PlayerConce[playerid][carro][conce_tune][component] > 0) {
			AddVehicleComponent(vehicleid, PlayerConce[playerid][carro][conce_tune][component]);
    	}
	}
	if (PlayerConce[playerid][carro][conce_tune][14] > -1) {
	    ChangeVehiclePaintjob(vehicleid, PlayerConce[playerid][carro][conce_tune][14]);
	}
	if (strlen(PlayerConce[playerid][carro][conce_textol]) > 4) {
	    setVehicleText(vehicleid, PlayerConce[playerid][carro][conce_textol]);
	}
}

stock checkVehicleAlarme(playerid, vehicleid) {

	if ( IsVehicleOwner( playerid, vehicleid) ) {
	    return 0;
	}
	foreach(new x : Player) {

	    for(new carro; carro != MAX_PLAYER_CARROS; carro++) {

	        if (PlayerConce[x][carro][conce_valid] && vehicleid == PlayerConce[x][carro][conce_vid] && PlayerConce[x][carro][conce_alarme]) {

				SendClientMessage(playerid, -1, "Você ativou o alarme do veículo!");
				ligarAlarme(vehicleid);
				// Avisar para o dono
				new string[128];
				format(string, sizeof string, "O alarme do seu {00FFFF}%s {FFFFFF}disparou, alguém está roubando o carro!", getVehicleName(vehicleid));
				SendClientMessage(x, -1, string);
				return 1;
	        }
	    }
	}
	return 1;
}

public OnVehicleModEx(playerid, vehicleid, componentid, price, illegal) {

	if (illegal) return SendClientMessage(playerid, COLOR_LIGHTRED, "* Esta peça é ilegal !");

	new string[256];
	format(string, sizeof string, "Você colocou a peça {00FFFF}%s {FFFFFF}no carro {00FFFF}%s, {FFFFFF}pagou {00AA00}$%s {FFFFFF}por ela.", GetComponentName(componentid), getVehicleName(vehicleid), FormatGrana(price));
	SendClientMessage(playerid, -1, string);
	if (GetPlayerMoney(playerid) > 0 ) {
		GivePlayerMoney(playerid, - price);
	}
	return 1;
}

public OnEnterExitModShop(playerid, enterexit, interiorid) {

	new string[128];
	new vehicleid = GetPlayerVehicleID(playerid);
	if ( enterexit == 0 || interiorid == 0) {

	    for(new carro; carro != MAX_PLAYER_CARROS; carro++) {

	        if (PlayerConce[playerid][carro][conce_valid] && vehicleid == PlayerConce[playerid][carro][conce_vid]) {
                saveVehicleTunning(playerid, carro);
				break ;
	        }
	    }
	    format(string, sizeof string, " Você terminou de tunar o carro {00FFFF}%s{FFFFFF}!", getVehicleName(vehicleid));
	    SendClientMessage(playerid, -1, string);
	} else {
	    if (enterexit) {
	    	format(string, sizeof string, " Você está pronto para tunar o carro {00FFFF}%s{FFFFFF}!", getVehicleName(vehicleid));
	    	SendClientMessage(playerid, -1, string);
		}
	}
	#if defined conce_OnEnterExitModShop
	    return conce_OnEnterExitModShop(playerid, enterexit, interiorid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnEnterExitModShop
	#undef OnEnterExitModShop
#else
	#define _ALS_OnEnterExitModShop
#endif
#define OnEnterExitModShop conce_OnEnterExitModShop
#if defined conce_OnEnterExitModShop
	forward conce_OnEnterExitModShop(playerid, enterexit, interiorid);
#endif

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	for(new carro; carro != MAX_PLAYER_CARROS; carro++)
	{
		if (PlayerConce[playerid][carro][conce_valid] && vehicleid == PlayerConce[playerid][carro][conce_vid])
		{
            PlayerConce[playerid][carro][conce_tune][14] = paintjobid;
  			saveVehicleTunning(playerid, carro);
			break ;
   		}
   	}
	#if defined conce_OnVehiclePaintjob
	    return conce_OnVehiclePaintjob(playerid, vehicleid, paintjobid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnVehiclePaintjob
	#undef OnVehiclePaintjob
#else
	#define _ALS_OnVehiclePaintjob
#endif
#define OnVehiclePaintjob conce_OnVehiclePaintjob
#if defined conce_OnVehiclePaintjob
	forward conce_OnVehiclePaintjob(playerid, vehicleid, paintjobid);
#endif


public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	for(new carro; carro != MAX_PLAYER_CARROS; carro++)
	{
		if (PlayerConce[playerid][carro][conce_valid] && vehicleid == PlayerConce[playerid][carro][conce_vid])
		{
			PlayerConce[playerid][carro][conce_color][0] = color1;
           	PlayerConce[playerid][carro][conce_color][1] = color2;
           	saveVehicleTunning(playerid, carro);
			break;
   		}
   	}
	if (GetPlayerMoney(playerid) > 0) GivePlayerMoney(playerid, -1);

	#if defined conce_OnVehicleRespray
	    return conce_OnVehicleRespray(playerid, vehicleid, color1, color2);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnVehicleRespray
	#undef OnVehicleRespray
#else
	#define _ALS_OnVehicleRespray
#endif
#define OnVehicleRespray conce_OnVehicleRespray
#if defined conce_OnVehicleRespray
	forward conce_OnVehicleRespray(playerid, vehicleid, color1, color2);
#endif

public OnVehicleSpawn(vehicleid)
{
	foreach(new playerid : Player) {

	    if (playerLogado[playerid]) {

			for(new carro; carro != MAX_PLAYER_CARROS; carro++) {

				if (PlayerConce[playerid][carro][conce_valid] && vehicleid == PlayerConce[playerid][carro][conce_vid]) {
                    setVehicleTunning(playerid, carro);
					return 1;
		   		}
		   	}
	    }
	}

	#if defined conce_OnVehicleSpawn
	    return conce_OnVehicleSpawn(vehicleid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnVehicleSpawn
	#undef OnVehicleSpawn
#else
	#define _ALS_OnVehicleSpawn
#endif
#define OnVehicleSpawn conce_OnVehicleSpawn
#if defined conce_OnVehicleSpawn
	forward conce_OnVehicleSpawn(vehicleid);
#endif

stock resetSlotCarro(playerid, carroid) {

	if ( !PlayerConce[playerid][carroid][conce_valid]) {
	    return 1;
	}

	PlayerConce[playerid][carroid][conce_valid] = 0;
	PlayerConce[playerid][carroid][conce_preco] = 0;
	PlayerConce[playerid][carroid][conce_model] = 400;

	for(new posicao; posicao != 4; posicao++) {
	  	PlayerConce[playerid][carroid][conce_pos][posicao] = 0.0;
	}
	for(new component; component != 14; component++) {
	  	PlayerConce[playerid][carroid][conce_tune][component] = 0;
	}
	PlayerConce[playerid][carroid][conce_tune][14] = -1;

	saveVeiculo(playerid, carroid);
	saveVehicleTunningReset(playerid, carroid);
	removeVehiclePlate(PlayerConce[playerid][carroid][conce_vid]);

	textDestroyVehicle(PlayerConce[playerid][carroid][conce_vid]);
	PlayerConce[playerid][carroid][conce_vid] = INVALID_VEHICLE_ID;
	
	return 1;
}

stock saveVehicleTunningReset(playerid, carro) {
	if ( !PlayerConce[playerid][carro][conce_valid]) {
	    return 0;
	}
	new string_veiculo[255];
	mysql_format(mySQL_Server, string_veiculo, sizeof (string_veiculo), "UPDATE player SET `tune_%d` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d' WHERE `id` = '%d'",
    carro,PlayerConce[playerid][carro][conce_tune][0],PlayerConce[playerid][carro][conce_tune][1],PlayerConce[playerid][carro][conce_tune][2],
    PlayerConce[playerid][carro][conce_tune][3],PlayerConce[playerid][carro][conce_tune][4],PlayerConce[playerid][carro][conce_tune][5],
    PlayerConce[playerid][carro][conce_tune][6],PlayerConce[playerid][carro][conce_tune][7],PlayerConce[playerid][carro][conce_tune][8],
    PlayerConce[playerid][carro][conce_tune][9],PlayerConce[playerid][carro][conce_tune][10],PlayerConce[playerid][carro][conce_tune][11],
    PlayerConce[playerid][carro][conce_tune][12],PlayerConce[playerid][carro][conce_tune][13],PlayerConce[playerid][carro][conce_tune][14], PlayerInfo[playerid][pID]);
    mysql_tquery(mySQL_Server, string_veiculo);

    return 1;
}

stock saveVehicleTunning(playerid, carro) {
	if ( !PlayerConce[playerid][carro][conce_valid]) {
	    return 0;
	}
	new vehicleid = PlayerConce[playerid][carro][conce_vid];
	for(new component; component != 14; component++) {
    	PlayerConce[playerid][carro][conce_tune][component] = GetVehicleComponentInSlot(vehicleid, component);
	}
	new string_veiculo[255];
	mysql_format(mySQL_Server, string_veiculo, sizeof (string_veiculo), "UPDATE player SET `tune_%d` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d' WHERE `id` = '%d'",
    carro,PlayerConce[playerid][carro][conce_tune][0],PlayerConce[playerid][carro][conce_tune][1],PlayerConce[playerid][carro][conce_tune][2],
    PlayerConce[playerid][carro][conce_tune][3],PlayerConce[playerid][carro][conce_tune][4],PlayerConce[playerid][carro][conce_tune][5],
    PlayerConce[playerid][carro][conce_tune][6],PlayerConce[playerid][carro][conce_tune][7],PlayerConce[playerid][carro][conce_tune][8],
    PlayerConce[playerid][carro][conce_tune][9],PlayerConce[playerid][carro][conce_tune][10],PlayerConce[playerid][carro][conce_tune][11],
    PlayerConce[playerid][carro][conce_tune][12],PlayerConce[playerid][carro][conce_tune][13],PlayerConce[playerid][carro][conce_tune][14], PlayerInfo[playerid][pID]);
    mysql_tquery(mySQL_Server, string_veiculo);

    return 1;
}

stock saveVeiculos(playerid) {

	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {

		if (PlayerConce[playerid][carro][conce_valid]) {
            saveVeiculo(playerid, carro);
		}
	}
	return 1;
}

stock saveVeiculo(playerid, carro)
{
	if (carro < 0 || carro >= MAX_PLAYER_CARROS || !playerLogado[playerid])
	    return false;

	new string_veiculo[385];

    if ( !PlayerConce[playerid][carro][conce_estacionado]) {
		GetVehiclePos(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1], PlayerConce[playerid][carro][conce_pos][2]);
		GetVehicleZAngle(PlayerConce[playerid][carro][conce_vid],PlayerConce[playerid][carro][conce_pos][3]);
	}
	GetVehicleHealth(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_health]);
	if ( PlayerConce[playerid][carro][conce_health] < 250) {
	    PlayerConce[playerid][carro][conce_health] = 251;
	}
    mysql_format(mySQL_Server, string_veiculo, sizeof (string_veiculo), "UPDATE `player` SET `veiculo_%d` = '%d|%d|%.2f|%.2f|%.2f|%.2f|%.0f|%d|%d|%d|%d|%d|%d|%d|%d|%d|%s|%s' WHERE `id` = '%d'",
    carro,PlayerConce[playerid][carro][conce_valid],PlayerConce[playerid][carro][conce_model],
    PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1],PlayerConce[playerid][carro][conce_pos][2],
    PlayerConce[playerid][carro][conce_pos][3],PlayerConce[playerid][carro][conce_health],
    PlayerConce[playerid][carro][conce_color][0],PlayerConce[playerid][carro][conce_color][1], PlayerConce[playerid][carro][conce_preco],PlayerConce[playerid][carro][conce_gasolina],
	PlayerConce[playerid][carro][conce_estacionado],PlayerConce[playerid][carro][conce_seguro],PlayerConce[playerid][carro][conce_alarme],PlayerConce[playerid][carro][conce_date],
	PlayerConce[playerid][carro][conce_despesas],PlayerConce[playerid][carro][conce_placa],PlayerConce[playerid][carro][conce_textol], PlayerInfo[playerid][pID]);
    mysql_tquery(mySQL_Server, string_veiculo);

    return 1;
}

stock loadVeiculos(playerid)
{
	new string[128];

	mysql_format(mySQL_Server, string, sizeof (string), "SELECT * FROM `player` WHERE ID = '%d' LIMIT 1", PlayerInfo[playerid][pID]);
    mysql_tquery(mySQL_Server, string, "onLoadPlayerThings", "i", playerid);
}

serverCallback: onLoadPlayerThings(playerid)
{
	new row_count;
    cache_get_row_count(row_count);

	if (row_count)
	{
	    new string_save[355];
	    new string_read[18][128];
	    new string[128];
		for(new carro; carro < MAX_PLAYER_CARROS; carro++)
		{
		    // Veiculo informações
			format(string, sizeof string, "veiculo_%d", carro);
			cache_get_value_name(0, string, string_save);

			split(string_save, string_read, '|');

			PlayerConce[playerid][carro][conce_valid]  	 = strval(string_read[0]);
			PlayerConce[playerid][carro][conce_model]  	 = strval(string_read[1]);
			PlayerConce[playerid][carro][conce_pos][0] 	 = floatstr(string_read[2]);
			PlayerConce[playerid][carro][conce_pos][1] 	 = floatstr(string_read[3]);
			PlayerConce[playerid][carro][conce_pos][2] 	 = floatstr(string_read[4]);
			PlayerConce[playerid][carro][conce_pos][3] 	 = floatstr(string_read[5]);
			PlayerConce[playerid][carro][conce_health] 	 = floatstr(string_read[6]);
			PlayerConce[playerid][carro][conce_color][0] = strval(string_read[7]);
			PlayerConce[playerid][carro][conce_color][1] = strval(string_read[8]);
			PlayerConce[playerid][carro][conce_preco] 	 = strval(string_read[9]);
			PlayerConce[playerid][carro][conce_gasolina] = strval(string_read[10]);
			PlayerConce[playerid][carro][conce_estacionado] = strval(string_read[11]);
			PlayerConce[playerid][carro][conce_seguro] 	 = strval(string_read[12]);
			PlayerConce[playerid][carro][conce_alarme]   = strval(string_read[13]);
			PlayerConce[playerid][carro][conce_date] 	 = strval(string_read[14]);
			PlayerConce[playerid][carro][conce_despesas] = strval(string_read[15]);
			format(PlayerConce[playerid][carro][conce_placa], 25, string_read[16]);
			format(PlayerConce[playerid][carro][conce_textol], 75, string_read[17]);

			// Tunning
			format(string, sizeof string, "tune_%d", carro);
			cache_get_value_name(0, string, string_save);

			split(string_save, string_read, '|');

			for(new component; component != 15; component++) {
		    	PlayerConce[playerid][carro][conce_tune][component] = strval(string_read[component]);
			}
		}
		for(new index; index != MAX_PLAYER_ATTACHED_OBJECTS; index++) {
		
		    // Acessorios Informações
			format(string, sizeof string, "itens_%d", index);
			cache_get_value_name(0, string, string_save);
			
			split(string_save, string_read, '|');
			
			format(acessorioInfo[playerid][index][acessorioNome], 75, string_read[1]);
			acessorioInfo[playerid][index][acessorioValid]  = strval(string_read[0]);
			acessorioInfo[playerid][index][acessorioModelo] = strval(string_read[2]);
			acessorioInfo[playerid][index][acessorioBone] 	= strval(string_read[3]);
			// Coordenadas
			acessorioInfo[playerid][index][acessorioPos][0] = floatstr(string_read[4]);
			acessorioInfo[playerid][index][acessorioPos][1] = floatstr(string_read[5]);
			acessorioInfo[playerid][index][acessorioPos][2] = floatstr(string_read[6]);
			// Rotação
			acessorioInfo[playerid][index][acessorioRot][0] = floatstr(string_read[7]);
			acessorioInfo[playerid][index][acessorioRot][1] = floatstr(string_read[8]);
			acessorioInfo[playerid][index][acessorioRot][2] = floatstr(string_read[9]);
			// Tamanho
			acessorioInfo[playerid][index][acessorioTam][0] = floatstr(string_read[10]);
			acessorioInfo[playerid][index][acessorioTam][1] = floatstr(string_read[11]);
			acessorioInfo[playerid][index][acessorioTam][2] = floatstr(string_read[12]);
		}
	}
	SpawnCarros(playerid);
}

stock checkPlayerLimitVeh(playerid)
{
	if ( PlayerInfo[playerid][pVIP] < 1 && CountPlayerCarros(playerid) >= 1) return false;
	
	if ( PlayerInfo[playerid][pVIP] < 5 && CountPlayerCarros(playerid) >= 2) return false;

	if ( PlayerInfo[playerid][pVIP] < 7 && CountPlayerCarros(playerid) >= 3) return false;
	
	if (CountPlayerCarros(playerid) >= 4) return false;

	return true;
}

public OnPlayerConnect(playerid) {
   	for( new carro; carro < MAX_PLAYER_CARROS; carro++) {
   	    PlayerConce[playerid][carro][conce_valid] = 0;
   	    PlayerConce[playerid][carro][conce_vid]   = INVALID_VEHICLE_ID;
   	}
	for(new index; index != MAX_PLAYER_ATTACHED_OBJECTS; index++) {

		format(acessorioInfo[playerid][index][acessorioNome], 75, "Nenhum");
		acessorioInfo[playerid][index][acessorioValid]  = 0;
		acessorioInfo[playerid][index][acessorioModelo] = 0;
		acessorioInfo[playerid][index][acessorioBone] 	= 0;
		// Coordenadas
		acessorioInfo[playerid][index][acessorioPos][0] = 0.0;
		acessorioInfo[playerid][index][acessorioPos][1] = 0.0;
		acessorioInfo[playerid][index][acessorioPos][2] = 0.0;
		// Rotação
		acessorioInfo[playerid][index][acessorioRot][0] = 0.0;
		acessorioInfo[playerid][index][acessorioRot][1] = 0.0;
		acessorioInfo[playerid][index][acessorioRot][2] = 0.0;
		// Tamanho
		acessorioInfo[playerid][index][acessorioTam][0] = 1.0;
		acessorioInfo[playerid][index][acessorioTam][1] = 1.0;
		acessorioInfo[playerid][index][acessorioTam][2] = 1.0;
	}
   	
	#if defined conce_OnPlayerConnect
	    return conce_OnPlayerConnect(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerConnect
	#undef OnPlayerConnect
#else
	#define _ALS_OnPlayerConnect
#endif
#define OnPlayerConnect conce_OnPlayerConnect
#if defined conce_OnPlayerConnect
	forward conce_OnPlayerConnect(playerid);
#endif


CMD:veiculo(playerid, params[])
{
	if (isnull(params))
	{
	    SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /veiculo [Nome]");
	    SendClientMessage(playerid, -1, "Nomes disponíveis: Ajuda | Comprar | Revender | Localizar | Estacionar | Seguro | Alarme | Cor");
	    return true;
	}

	new string[356];
	if (!strcmp(params, "ajuda", true))
	{
	    SendClientMessage(playerid, -1, " ");
	    SendClientMessage(playerid, -1, "Algumas informações:");
	    SendClientMessage(playerid, -1, "Ao comprar um carro, o valor de revenda é {FFFF00}3 vezes menor{FFFFFF} que o preço original");
        SendClientMessage(playerid, -1, "O tunning do carro salva automaticamente, basta ir em alguma loja {FFFF00}TransFender {FFFFFF}e tuná-lo");
        SendClientMessage(playerid, -1, "Caso você não estacione o carro em algum local, ele será salvo na {FFFF00}ultima posição {FFFFFF}que foi encontrado");
        SendClientMessage(playerid, -1, "Você pode ter no máximo {FFFF00}5 (Cinco){FFFFFF} carros");
        SendClientMessage(playerid, -1, "Os carros serão criados quando você logar, e destruidos ao desconectar do servidor");
		SendClientMessage(playerid, -1, "Comandos que podem ser utilizados:");
		SendClientMessage(playerid, -1, "/veiculo ajuda | /veiculo comprar | /veiculo revender | /veiculo localizar | /veiculo removertunning");
        SendClientMessage(playerid, -1, "/veiculo estacionar | /veiculo seguro | /veiculo alarme | /veiculo | /trancar");
	}
	else if (!strcmp(params, "comprar", true)) {

    	new vehid;
	    if ((vehid = GetPlayerVehicleID(playerid)) == INVALID_VEHICLE_ID || !IsPlayerInAnyVehicle(playerid)) {
			return SendClientMessage(playerid, -1, "Você precisa estar dentro do veículo para comprar !");
	    }
		for (new carro; carro < sizeof (CarrosConce); carro ++) {
		
		    if (vehid == CarrosConce[carro][ConceID]) {
				
				if (PlayerInfo[playerid][pVIP] < 1 && CountPlayerCarros(playerid) >= 1) {
				    return SendClientMessage(playerid, -1, "Apenas jogadores {00FFFF}VIP {FFFFFF}podem ter mais de {00FFFF}1 {FFFFFF}carros !"), RemovePlayerFromVehicle(playerid);
				}

				if (PlayerInfo[playerid][pVIP] < 5 && CountPlayerCarros(playerid) >= 2) {
				    return SendClientMessage(playerid, -1, "Apenas jogadores {00FFFF}SÓCIO-POWER {FFFFFF}podem ter mais de {00FFFF}2 {FFFFFF}carros !"), RemovePlayerFromVehicle(playerid);
				}

				if (PlayerInfo[playerid][pVIP] < 7 && CountPlayerCarros(playerid) >= 3) {
					return SendClientMessage(playerid, -1, "Apenas jogadores {00FFFF}SÓCIO-PLATINA {FFFFFF}podem ter mais de {00FFFF}3 {FFFFFF}carros !"), RemovePlayerFromVehicle(playerid);
				}
				
				if (CountPlayerCarros(playerid) >= 4) return SendClientMessage(playerid, -1, "Você atingiu o máximo de 4 veículos na sua conta."), RemovePlayerFromVehicle(playerid);
				
		        if (PlayerInfo[playerid][pLevel] < CarrosConce[carro][ConceNivel]) {
		            return SendClientMessage(playerid, -1, "Você não tem nível suficiênte !"), RemovePlayerFromVehicle(playerid);
		        }
		        
		        SetPVarInt(playerid, "buyVehicleID", carro), SetPVarInt(playerid, "idItemBuy", 18);
		        
		        buyPlayerItem(playerid, 18, CarrosConce[carro][ConceValue]);
		        
		        addOrgMoney(ID_ORG_GOVERNO, CarrosConce[carro][ConceValue]/2);
		        
		        return 1;
		    }
		}
		SendClientMessage(playerid, -1, "Você não pode comprar este veículo !");
	}
	else if (!strcmp(params, "localizar", true))
	{
		new player_carro;
		MEGAString [0] = EOS;
		strcat(MEGAString, "Carro\tLocal\tDespesas\tVencimento\n");

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid]) {

		        new Float:x, Float:y, Float:z;
		        GetVehiclePos(PlayerConce[playerid][carro][conce_vid], x, y, z);

		        if ( getdate() >= (PlayerConce[playerid][carro][conce_date] - 2) ) {
		        	format(string, sizeof string, "{00FFFF}%s\t{FFFF00}%s\tIPVA e Documentos {00AA00}$%s {FFFFFF}\t{FF0000}VENCIDO\n",getVehicleName(PlayerConce[playerid][carro][conce_vid]), GetPoint2DZone(x, y, z),
					FormatGrana(PlayerConce[playerid][carro][conce_despesas]));
		        } else {
		        	format(string, sizeof string, "{00FFFF}%s\t{FFFF00}%s\tIPVA e Documentos {00AA00}$%s {FFFFFF}\t%d dias\n",getVehicleName(PlayerConce[playerid][carro][conce_vid]), GetPoint2DZone(x, y, z),
					FormatGrana(PlayerConce[playerid][carro][conce_despesas]), (PlayerConce[playerid][carro][conce_date] - 2) - getdate());
				}
				strcat(MEGAString, string);

		        SelectCarros[playerid][player_carro] = carro;
		        player_carro ++;
		    }
		}

		ShowPlayerDialog(playerid, 89, DIALOG_STYLE_TABLIST_HEADERS, "Localizar seus carros", MEGAString, "Localizar", "Fechar");
	}
	else if (!strcmp(params, "estacionar", true)) {

        new vehid,
			Float:healthVehicle;
			
	    if ((vehid = GetPlayerVehicleID(playerid)) == INVALID_VEHICLE_ID || !IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você precisa estar dentro do seu veículo para estacioná-lo !");

	    if (IsPlayerInPublic(playerid) && IsVehicleInDetran(GetPlayerVehicleID(playerid))) return SendClientMessage(playerid, -1, "Você não pode estacionar seu veículo aqui.");

		GetVehicleHealth(vehid, healthVehicle);

	    if (healthVehicle < 800.0) {
	        return SendClientMessage(playerid, -1, "O veículo está com a lataria muito danificada, conserte antes de estaciona-lo.");
	    }
	    
		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehid) {

		        new Float:vehHealth;
		        new vehDamageStatus[4];
				GetVehiclePos(PlayerConce[playerid][carro][conce_vid], PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1], PlayerConce[playerid][carro][conce_pos][2]);
				GetVehicleZAngle(PlayerConce[playerid][carro][conce_vid],PlayerConce[playerid][carro][conce_pos][3]);
				GetVehicleHealth(PlayerConce[playerid][carro][conce_vid],vehHealth);
				GetVehicleDamageStatus(PlayerConce[playerid][carro][conce_vid], vehDamageStatus[0], vehDamageStatus[1], vehDamageStatus[2], vehDamageStatus[3]);
				PlayerConce[playerid][carro][conce_estacionado] = 1;
                saveVeiculo(playerid, carro);

                textDestroyVehicle(PlayerConce[playerid][carro][conce_vid]);
                PlayerConce[playerid][carro][conce_vid] = CreateVehicle(PlayerConce[playerid][carro][conce_model],
				PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1], PlayerConce[playerid][carro][conce_pos][2],PlayerConce[playerid][carro][conce_pos][3],
				PlayerConce[playerid][carro][conce_color][0], PlayerConce[playerid][carro][conce_color][1], -1);
                setVehicleTunning(playerid, carro);
                PlayerInfo[playerid][pActualCarro] = PlayerConce[playerid][carro][conce_vid];
                PutPlayerInVehicle(playerid, PlayerConce[playerid][carro][conce_vid], 0);
                SetVehicleHealth(PlayerConce[playerid][carro][conce_vid], vehHealth);
                UpdateVehicleDamageStatus(PlayerConce[playerid][carro][conce_vid],vehDamageStatus[0],vehDamageStatus[1],vehDamageStatus[2],vehDamageStatus[3]);

                format(string, sizeof string, "Você estacionou seu {00FFFF}%s {FFFFFF}em {FFFF00}%s. {FFFFFF}Agora ele irá nascer sempre aqui!", getVehicleName(vehid),
				GetPoint2DZone(PlayerConce[playerid][carro][conce_pos][0],PlayerConce[playerid][carro][conce_pos][1], PlayerConce[playerid][carro][conce_pos][2]));
				SendClientMessage(playerid, -1, string);
				
				return 1;
			}
		}
		SendClientMessage(playerid, -1, "Este veículo não é seu !");
	}
	else if (!strcmp(params, "alarme", true))
	{
        new vehid = GetPlayerProxCar(playerid);
	    if ( vehid == INVALID_VEHICLE_ID) {
			return SendClientMessage(playerid, -1, "Você precisa estar próximo do seu veículo para ativar ou desativar o alarme !");
	    }

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehid) {

				if ( !PlayerConce[playerid][carro][conce_alarme] ) {
					PlayerConce[playerid][carro][conce_alarme] = 1;
					format(string, sizeof(string), "* %s ligou o alarme do veículo", PlayerName[playerid]);
					SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
                    format(string, sizeof string, "Você ativou o alarme do seu {00FFFF}%s {FFFFFF}!", getVehicleName(vehid));
				} else {
				    desligarAlarme(vehid);
					PlayerConce[playerid][carro][conce_alarme] = 0;
					format(string, sizeof(string), "* %s desligou o alarme do veículo", PlayerName[playerid]);
					SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
                    format(string, sizeof string, "Você desativou o alarme do seu {00FFFF}%s {FFFFFF}!", getVehicleName(vehid));
				}
				SendClientMessage(playerid, -1, string);
				SoundVehicle(vehid, 17006, 30.0);

				saveVeiculo(playerid, carro);
				return 1;
			}
		}
		SendClientMessage(playerid, -1, "Este veículo não é seu !");
	}
	else if (!strcmp(params, "revender", true)) {

        if (!IsPlayerInRangeOfPoint(playerid, 2.0, 1167.8572,1342.1548,673.3744)) {
		    return SendClientMessage(playerid, -1, "Você não está na {00FFFF}Revendedora & Seguradora{FFFFFF}, use /gps para saber o local!");
		}

		new player_carro;
		MEGAString [0] = EOS;
		strcat(MEGAString, "Carro\tSeguro\tValor de revenda\n");

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid]) {

		        format(string, sizeof string, "{00FFFF}%s\t%s\t{00AA00}$%s\n",
				getVehicleName(PlayerConce[playerid][carro][conce_vid]),
				PlayerConce[playerid][carro][conce_seguro] ? ("{00AA00}Possui") : ("{FF0000}Não possui"),
				FormatGrana(PlayerConce[playerid][carro][conce_preco]));
				strcat(MEGAString, string);

		        SelectCarros[playerid][player_carro] = carro;
		        player_carro ++;
		    }
		}
		ShowPlayerDialog(playerid, 96, DIALOG_STYLE_TABLIST_HEADERS, "Revender seu veículo", MEGAString, "Revender", "Fechar");
	}
	else if (!strcmp(params, "removertunning", true)) {
	
        new vehid = GetPlayerProxCar(playerid);
	    if ( vehid == INVALID_VEHICLE_ID) {
			return SendClientMessage(playerid, -1, "Você precisa estar próximo do seu veículo para remover o tunning !");
	    }

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehid) {

				for(new component; component != 14; component++) {
			    	PlayerConce[playerid][carro][conce_tune][component] = 0;
			    	RemoveVehicleComponent(vehid, GetVehicleComponentInSlot(vehid, component));
				}
				PlayerConce[playerid][carro][conce_tune][14] = -1;
				ChangeVehiclePaintjob(vehid, 3);
				saveVehicleTunningReset(playerid, carro);
				
				format(string, sizeof string, "Você removeu o tunning do seu {00FFFF}%s {FFFFFF}!", getVehicleName(vehid));
				SendClientMessage(playerid, -1, string);
				return 1;
			}
		}
		SendClientMessage(playerid, -1, "Este veículo não é seu !");
	}
	else if (!strcmp(params, "seguro", true)) {

		if (!IsPlayerInRangeOfPoint(playerid, 2.0, 1167.3950,1348.2433,673.3744)) {
		    return SendClientMessage(playerid, -1, "Você não está na {00FFFF}Revendedora & Seguradora{FFFFFF}, use /gps para saber o local!");
		}

		new player_carro;
		MEGAString [0] = EOS;
		strcat(MEGAString, "Nome do carro\tSeguro\tCusto do seguro\n");

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {
		
			new valorseguro = PlayerConce[playerid][carro][conce_preco] / 29;

		    if (PlayerConce[playerid][carro][conce_valid]) {

		        format(string, sizeof string, "{00FFFF}%s\t%s\t{00AA00}$%d\n",
				getVehicleName(PlayerConce[playerid][carro][conce_vid]),
				PlayerConce[playerid][carro][conce_seguro] ? ("{00FF00}SIM") : ("{FF0000}NÃO"),
				valorseguro);
				strcat(MEGAString, string);

		        SelectCarros[playerid][player_carro] = carro;
		        player_carro ++;
		    }
		}
		ShowPlayerDialog(playerid, 97, DIALOG_STYLE_TABLIST_HEADERS, "Comprar seguro para seu veiculo", MEGAString, "Comprar", "Fechar");
	}
	else if (strfind(params, "cor", true) != -1) {

		strdel(params, 0, 3);

        new vehid;
	    if ( (vehid = GetPlayerVehicleID(playerid)) == INVALID_VEHICLE_ID || !IsPlayerInAnyVehicle(playerid)) {
			return SendClientMessage(playerid, -1, "Você precisa estar dentro do seu veículo para mudar a cor dele !");
	    }

		if ( GetPlayerMoney(playerid) < 1000 ) {

	    	SendClientMessage(playerid, -1, "Você não tem $1.000");
	    	return 1;
		}

		new setcolor1, setcolor2;
		if (sscanf(params, "dd", setcolor1, setcolor2)) {

	    	SendClientMessage(playerid, 0xBBBBBBFF, "{00FFFF} × {BBBBBB}Use: /veiculo Cor [cor1] [cor2]");
	    	SendClientMessage(playerid, -1, "O id da cor primária e secundário deve estar entre (-1 e 255)");
	    	return 1;
		}

		if ( (setcolor1 < -1 || setcolor1 > 255) || (setcolor2 < -1 || setcolor2 > 255) ) {

	    	SendClientMessage(playerid, -1, "O id da cor primária e secundária deve estar entre (-1 e 255)");
	    	return 1;
		}

		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

		    if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehid) {

                format(string, sizeof string, "Você mudou a cor do seu {00FFFF}%s {FFFFFF}(Cor primária: %d | Cor secundária: %d) -$1.000", getVehicleName(vehid), setcolor1, setcolor2);
				SendClientMessage(playerid, -1, string);

				PlayerConce[playerid][carro][conce_color][0] = setcolor1;
				PlayerConce[playerid][carro][conce_color][1] = setcolor2;

				ChangeVehicleColor(vehid, setcolor1, setcolor2);

				saveVeiculo(playerid, carro);

				return 1;
			}
		}
		SendClientMessage(playerid, -1, "Este veículo não é seu !");

	} else {
	    SendClientMessage(playerid, -1, "Nomes disponíveis: Ajuda | Comprar | Revender | Localizar | Estacionar | Seguro | Alarme | Cor | Removertunning");
	}
	return 1;
}
