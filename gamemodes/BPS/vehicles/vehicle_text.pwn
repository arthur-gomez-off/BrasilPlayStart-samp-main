/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
		 				   Módulo: Texto em carros
						 ==========================

\**--------------------------------------------------------------------------**/

//#include <a_samp>

enum vTextEnum {

	vTextObject1,
	vTextObject2,
}
new vTextInfo[MAX_VEHICLES][vTextEnum];

enum enumCText {

	vTextModel,
	Float:vTextCoord,
}

new ModelInfoCoords[][enumCText] =
{
// modelo   Attach Texto
	{565,	0.9590},///
	{559,	1.0918},///
	{561,	1.0918},///
	{603,	1.2232},///
	{560,	1.0542},///
	{587,	1.1669},///
	{506,	1.0667},///
	{402,	1.1769},///
	{558,	1.0730},///
	{475,	1.0730},///
	{495,	1.2044},///
	{477,	1.1857},///
	{480,	0.9979},///
	{415,	1.0554},///
	{562,	1.0354},///
	{429,	1.0367},///
	{494,	1.0354},///
	{502,	1.0354},///
	{503,	1.0354},///
	{451,	1.0267},///
	{541,	1.0742},///
	{411,	1.1090}///
};

stock showPlayerDialogTexto(playerid) {

	MEGAString[0] = EOS;

	strcat(MEGAString, " Digite aqui um texto\n\n{FF5500}OBS: {AAAAAA}Você deve colocar um texto com no máximo 34 caracteres.\n");
	strcat(MEGAString, "Você também pode usar alguns códigos de cores para colorir seu texto\n\n");
	strcat(MEGAString, "{AAAAAA}Alguns códigos de cores:\n");
	strcat(MEGAString, "{FFFFFF}{ FF0000 } = {FF0000}Vermelho\n");
	strcat(MEGAString, "{FFFFFF}{ 0000FF } = {0000FF}Azul\n");
	strcat(MEGAString, "{FFFFFF}{ FF00FF } = {FF00FF}Rosa\n");
 	strcat(MEGAString, "{FFFFFF}{ FFFF00 } = {FFFF00}Amarelo\n");
    strcat(MEGAString, "{FFFFFF}{ FFFFFF } = {FFFFFF}Branco\n\n");
    strcat(MEGAString, "{FFFFFF}* OBS: Você deve utilizar o código da cor antes do Texto (SEM ESPAÇOS DENTROS DAS CHAVES)");

	ShowPlayerDialog(playerid, 901, DIALOG_STYLE_INPUT, " ", MEGAString, "Inserir", "Cancelar");
}

stock GetOffsetTexto(vehicleid, &Float:coord) {

    coord = 1.1090;

    for(new model; model != sizeof ModelInfoCoords; model++) {

        if (GetVehicleModel(vehicleid) == ModelInfoCoords[model][vTextModel]) {
            coord = ModelInfoCoords[model][vTextCoord];
            break;
        }
    }
}

stock IsVehicleSupportText(vehicleid) {

    for(new model; model != sizeof ModelInfoCoords; model++) {

        if (GetVehicleModel(vehicleid) == ModelInfoCoords[model][vTextModel]) {
            return 1;
        }
    }

	return 0;
}

stock resetVehiclesText() {

	for(new vehicleid; vehicleid != MAX_VEHICLES; vehicleid++) {
		vTextInfo[vehicleid][vTextObject1] = -1;
		vTextInfo[vehicleid][vTextObject2] = -1;
	}
}

stock removeVehicleText(vehicleid) {
	if (vehicleid < 1 || vehicleid >= MAX_VEHICLES) {
	    return 0;
	}
	DestroyDynamicObject(vTextInfo[vehicleid][vTextObject1]);
	DestroyDynamicObject(vTextInfo[vehicleid][vTextObject2]);

	vTextInfo[vehicleid][vTextObject1] = -1;
	vTextInfo[vehicleid][vTextObject2] = -1;
	return 1;
}

stock setVehicleText(vehicleid, text[]) {

	if (vehicleid < 1 || vehicleid >= MAX_VEHICLES) {
	    return 0;
	}
	if (vTextInfo[vehicleid][vTextObject1] != 0)DestroyDynamicObject(vTextInfo[vehicleid][vTextObject1]);
	if (vTextInfo[vehicleid][vTextObject2] != 0)DestroyDynamicObject(vTextInfo[vehicleid][vTextObject2]);

	vTextInfo[vehicleid][vTextObject1] = CreateDynamicObject(19173, -1.10794, -0.17881, -0.13230,   0.00000, 0.00000, 89.50240);
	vTextInfo[vehicleid][vTextObject2] = CreateDynamicObject(19173, 1.11731, -0.15837, -0.13230,   0.00000, 0.00000, 89.50240);

	SetDynamicObjectMaterialText(vTextInfo[vehicleid][vTextObject1], 1, " ");
	SetDynamicObjectMaterialText(vTextInfo[vehicleid][vTextObject2], 1, " ");

	SetDynamicObjectMaterialText(vTextInfo[vehicleid][vTextObject1], 0, text, OBJECT_MATERIAL_SIZE_256x128, "Arial", 37);
	SetDynamicObjectMaterialText(vTextInfo[vehicleid][vTextObject2], 0, text, OBJECT_MATERIAL_SIZE_256x128, "Arial", 37);

	new Float:offsetX, Float:offsetZ;

	GetOffsetTexto(vehicleid, offsetX);

	switch(GetVehicleModel(vehicleid)) {

	    case 415, 603: {
	        offsetZ = -0.43230;
	    }
	    default: {
	        offsetZ = -0.23230;
	    }
	}

	AttachDynamicObjectToVehicle(vTextInfo[vehicleid][vTextObject1], vehicleid, -offsetX, -0.17881, offsetZ,   0.00000, 0.00000, 89.50240);
    AttachDynamicObjectToVehicle(vTextInfo[vehicleid][vTextObject2], vehicleid, offsetX, -0.15837, offsetZ,   0.00000, 0.00000, 89.50240);

	foreach(new playerid : Player) {
	
		for(new carro; carro < MAX_PLAYER_CARROS; carro++) {

	   		if (PlayerConce[playerid][carro][conce_valid] && PlayerConce[playerid][carro][conce_vid] == vehicleid) {

				format(PlayerConce[playerid][carro][conce_textol], 75, text);
				saveVeiculo(playerid, carro);

				break;
			}
		}
	}
	return 1;
}

stock textDestroyVehicle(vehicleid) {

    removeVehicleText(vehicleid);
	return DestroyVehicle(vehicleid);
}

#if defined _ALS_DestroyVehicle
	#undef DestroyVehicle
#else
	#define _ALS_DestroyVehicle
#endif
#define DestroyVehicle textDestroyVehicle




