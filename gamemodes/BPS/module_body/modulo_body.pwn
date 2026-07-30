/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                      	Módulo: Body - Corpo no chão
						 ==========================

\**--------------------------------------------------------------------------**/

new LastDanoBody[MAX_PLAYERS];

new array_BodyParts[][] = {
	"Desconhecida",
	"Espancamento",
	"Desconhecida",
	"Tiro no Peito",
	"Tiro na Virilha",
	"Tiro no Braço Esquerdo",
	"Tiro no Braço Direito",
	"Tiro na Perna Esquerda",
	"Tiro na Perna Direita",
	"Tiro na Cabeça",
	"Esfaqueamento"
};

stock createPlayerBody(playerid, lastbodypart) {

	if (gettime() < GetPVarInt(playerid, "timerBody")) return 0;
	SetPVarInt(playerid, "timerBody", gettime() + 70);

	if (PlayerInfo[playerid][pTraining]) return 0;

	static Float:x, Float:y, Float:z, Float:ang, id, Text3D:textLabel;
	
	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, ang);
	
	id = CreateActor(GetPlayerSkin(playerid), x, y, z, ang);
	SetActorInvulnerable(id, false);
	SetActorHealth(id, 0.0);
	SetActorVirtualWorld(id, GetPlayerVirtualWorld(playerid));
	
	// Text 3d
	
	new string_body[85];
	format(string_body, sizeof string_body, "Corpo de %s\n\nA causa da morte foi: %s", PlayerName[playerid], array_BodyParts[lastbodypart]);
	
	textLabel = CreateDynamic3DTextLabel(string_body, 0xFFFFFFBB, x, y, z, 5.0);
	Streamer_SetIntData(STREAMER_TYPE_3D_TEXT_LABEL, textLabel, E_STREAMER_WORLD_ID, GetPlayerVirtualWorld(playerid));
	
	// Tempo para desaparecer
	SetTimerEx("destroyPlayerBody", 60000, false, "dd", id, _:textLabel);
	
	return 1;
}

serverCallback: destroyPlayerBody(id, Text3D:textLabel) {

	DestroyActor( id );
	DestroyDynamic3DTextLabel( textLabel );
}



