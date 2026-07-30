/*
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __


		                    	Brasil Play Start
                              	 ® 2013 - 2018
                             	by: Theus_Crazzy

 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __

*/

#include        	"BPS/module_logs/logs.pwn"                  /*		LOGs em Arquivos	*/
#include 			"BPS/module_defines/modulo_defines.pwn" 	/*		Defines Servidor	*/
#include 			"BPS/module_pastas/modulo_pastas.pwn"       /*		Pastas Servidor		*/
#include			"BPS/module_player/modulo_player.pwn"       /*		Módulo Jogadores	*/
#include 			"BPS/module_cores/modulo_cores.pwn" 		/*		Módulo Cores		*/

#include 			"BPS/props/trades/main.pwn"       			/*		Módulo Comércios	*/

#include 			"BPS/props/houses/main.pwn"       			/*		Módulo Casas		*/

#include 			"BPS/module_fazendas/modulo_fazenda.pwn"    /*		Módulo Fazendas		*/
#include 			"BPS/module_selection/modulo_selection.pwn" /*      Módulo Selection    */
#include 			"BPS/module_orgs/modulo_orgs.pwn"           /*      Módulo Organização  */
#include 			"BPS/module_arena/modulo_arena.pwn" 		/*      Módulo Arena	    */


/*----------------------------------- DEFINES ----------------------------------------*/

#define 				rcon_Liberada1 				"Theus_Crazzy"
#define 				rcon_Liberada2 				"Pedro_KilleR"
#define 				rcon_Liberada3 				"Rodrigo_FusioN"

/*----------------------------------- VARIÁVEIS --------------------------------------*/


/*	NORMAIS	 */
new
	g_PlayerLastVehicle[MAX_PLAYERS],
	g_PlayerLastTick[MAX_PLAYERS],
 	NoobDesativado,
	linkMusicLogin[255],
	Evento,
	vwa, inta,
	Float:ex,
	Float:ey,
	Float:ez,
	TempoGuerrabar2,
	TempoGuerrabar3,
	TempoGuerrabar5,
	Guerrandobar2 = 0,
	Guerrandobar3 = 0,
	Guerrandobar5 = 0,
	donobar = 0,
	donobar2 = 0,
	donobar3 = 0,
	Text:Reloginho1,
	Text:Reloginho3,
	Text:textVip[5],
	PlayerText:textPlayerVip[2][MAX_PLAYERS],
	PlayerBar:BarOrganizarInv[MAX_PLAYERS],
	Ouvintes[2],
	object_Fabricar[2],
	lixeiro_Governo = 15000
;

new
    PlayerText:textAbordagem[4][MAX_PLAYERS],
    PlayerText:textPlayerCash[MAX_PLAYERS]
;

/*	BOLEANAS  */
new
	bool:ChatKill[MAX_PLAYERS],
	bool:PlayerOuvinte[2][MAX_PLAYERS],
	bool:pegandoFogo[MAX_PLAYERS]
;

//--------------------------------------------------------------------------------------------------------
// Sistema de sequestro (criado por: Theus_Crazzy)

#define         ITEM_MODEL_CABECA			2908
#define         ITEM_MODEL_TRONCO			2907
#define         ITEM_MODEL_PERNA			2905
#define         ITEM_MODEL_BRACO			2906

new
	bool:beingAbducted[MAX_PLAYERS],        // Sendo sequestrado	(true ou false)
	bool:orgKidnapping[MAX_ORGS],           // Sequestros por org   (true ou false)
	bool:retirandoOrgaos[MAX_PLAYERS]		// Sendo retirado os órgãos da vítima
;

new
	sequestrosAtivo,                        // Variável para contar sequestros ativos
	resgateValor[MAX_PLAYERS],              // Valor do resgate do jogador
	Text3D:textRipOrgan[MAX_PLAYERS],		// Text da porcentagem dos órgãos
	usandoCativeiro[MAX_PLAYERS]
;

//--------------------------------------------------------------------------------------------------------

Float:GetXYInDireitaPlane(&Float:q, &Float:w, Float:a, Float:distance)
{
	q -= (distance * floatsin(-a-92.0, degrees));
	w -= (distance * floatcos(-a-92.0, degrees));
	return a;
}

Float:GetXYInFrontOfPoint(&Float:q, &Float:w, Float:a, Float:distance)
{
	q += (distance * floatsin(-a, degrees));
	w += (distance * floatcos(-a, degrees));
	return a;
}

Float:GetXYInTrasOfPoint(&Float:q, &Float:w, Float:a, Float:distance)
{
	q -= (distance * floatsin(-a, degrees));
	w -= (distance * floatcos(-a, degrees));
	return a;
}

Float:GetXYInEsquerda(&Float:q, &Float:w, Float:a, Float:distance)
{
	q -= (distance * floatsin(-a+52.0, degrees));
	w -= (distance * floatcos(-a+52.0, degrees));
	return a;
}

Float:GetXYInDireita(&Float:q, &Float:w, Float:a, Float:distance)
{
	q -= (distance * floatsin(-a-52.0, degrees));
	w -= (distance * floatcos(-a-52.0, degrees));
	return a;
}

//----------------------------------------------------------------------------------------------------------------------

stock Float:frandnorm(const RAND_MAX = 32767) return Float:random(RAND_MAX) / Float:RAND_MAX;

stock Float:randomfloat(const Float:max) return (frandnorm() * max);

stock CreateDynamicObjectBARTXT(model, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz)
{
    new obj = CreateDynamicObject(model, x, y, z,   rx, ry, rz);
    SetDynamicObjectMaterial(obj, 0, 0, "0", "0", 0);
    return obj;
}

stock CreateDynamicObjectMBR(model, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz)
{
    new obj = CreateDynamicObject(model, x, y, z,   rx, ry, rz);
    SetDynamicObjectMaterial(obj, 0, 8399, "vgs_shops", "villainnwall02_128", 0);
    return obj;
}

//--------------------------------------------------------------------------------------------------------
