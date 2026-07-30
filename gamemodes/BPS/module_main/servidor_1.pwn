/*
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __


		                    	Brasil Play Start
                              	 ® 2013 - 2017
                             	by: Theus_Crazzy

 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __

*/

#include 			"BPS/server_config.cfg"                 /*		Arquivo de configuração		*/

/*----------------------------------- DEFINES --------------------------------------*/

#define versao_GameMode				"RPG | Brasil v4.0"								/*	versão GameMode - Última mudança: 07/01/2020	*/
#define nome_Servidor 				"hostname Brasil Play Start © | (v4.0)" 		/*	nome do Servidor - Última mudança: 07/01/2020	*/
#define NOMESITE 					"weburl www.brasilplaystart.com.br"	 				/*	site do servidor - Última mudança: 22/07/2018	*/
#define RCONPASS 					"rcon_password 99K3128ASD91303AKMM"					/*	rcon do servidor - Última mudança: 07/01/2020	*/
#define MAX_ORGS                	36													// 	Máximo de organizações
#define GasMax             	 		100													//	Maximo de gasolina

/*----------------------------------- VARIÁVEIS --------------------------------------*/

main ()
{
	print("\nGameMode Brasil Play Start | carregada com sucesso!");
}

new MySQL:mySQL_Server;

new 
	MEGAString[3200],
	Text:textTelaLogin[8],
	Text:textLogo[2]
;
/*----------------------------------- CIDADE --------------------------------------*/

#include 			"BPS/module_main/modulo_main.pwn" 		/*		Config Geral			*/
#include 			"BPS/module_cidades/modulo_ls.pwn" 		/*		Modificar a cidade		*/

/*----------------------------------- NOMES SERVER --------------------------------------*/

static const NomesServer[][] =
{
	"hostname Brasil Play Start | v4.0 [SENHA: bpslove]"
};

stock MudarNomeServer()
{
	new rdon = random(sizeof(NomesServer));
	SendRconCommand(NomesServer[rdon]);
}

//------------------------------------------------------------------------------------

CreateTelaLogin ()
{
	textTelaLogin[0] = TextDrawCreate(-7.333302, -21.140741, "_");
	TextDrawLetterSize(textTelaLogin[0], 0.538332, 52.414813);
	TextDrawTextSize(textTelaLogin[0], 196.000000, 0.000000);
	TextDrawAlignment(textTelaLogin[0], 1);
	TextDrawColor(textTelaLogin[0], 255);
	TextDrawUseBox(textTelaLogin[0], 1);
	TextDrawBoxColor(textTelaLogin[0], 255);
	TextDrawSetShadow(textTelaLogin[0], 0);
	TextDrawBackgroundColor(textTelaLogin[0], 255);
	TextDrawFont(textTelaLogin[0], 1);
	TextDrawSetProportional(textTelaLogin[0], 1);

	textTelaLogin[1] = TextDrawCreate(26.600017, 242.601776, "_");
	TextDrawLetterSize(textTelaLogin[1], 0.089666, 3.217778);
	TextDrawTextSize(textTelaLogin[1], 168.000000, 0.000000);
	TextDrawAlignment(textTelaLogin[1], 1);
	TextDrawColor(textTelaLogin[1], 16777215);
	TextDrawUseBox(textTelaLogin[1], 1);
	TextDrawBoxColor(textTelaLogin[1], 139488511);
	TextDrawSetShadow(textTelaLogin[1], 0);
	TextDrawBackgroundColor(textTelaLogin[1], 255);
	TextDrawFont(textTelaLogin[1], 2);
	TextDrawSetProportional(textTelaLogin[1], 1);

	textTelaLogin[2] = TextDrawCreate(68.999984, 249.733428, "CONECTAR ->");
	TextDrawLetterSize(textTelaLogin[2], 0.245666, 1.479703);
	TextDrawTextSize(textTelaLogin[2], 135.000000, 10.000000);
	TextDrawAlignment(textTelaLogin[2], 1);
	TextDrawColor(textTelaLogin[2], -1);
	TextDrawUseBox(textTelaLogin[2], 0);
	TextDrawBoxColor(textTelaLogin[2], 255);
	TextDrawSetShadow(textTelaLogin[2], 0);
	TextDrawBackgroundColor(textTelaLogin[2], 255);
	TextDrawFont(textTelaLogin[2], 2);
	TextDrawSetProportional(textTelaLogin[2], 1);
	TextDrawSetSelectable(textTelaLogin[2], 1);

	textTelaLogin[3] = TextDrawCreate(99.933219, 276.367248, "Esqueci minha senha");
	TextDrawLetterSize(textTelaLogin[3], 0.207333, 1.118814);
	TextDrawTextSize(textTelaLogin[3], 169.000000, 8.0);
	TextDrawAlignment(textTelaLogin[3], 1);
	TextDrawColor(textTelaLogin[3], -2054781185);
	TextDrawUseBox(textTelaLogin[3], 0);
	TextDrawBoxColor(textTelaLogin[3], -1061109505);
	TextDrawSetShadow(textTelaLogin[3], 0);
	TextDrawBackgroundColor(textTelaLogin[3], 255);
	TextDrawFont(textTelaLogin[3], 1);
	TextDrawSetProportional(textTelaLogin[3], 1);
	TextDrawSetSelectable(textTelaLogin[3], 1);

	textTelaLogin[4] = TextDrawCreate(72.833129, 76.722549, "COMPUTADOR : ~n~ANDROID :");
	TextDrawLetterSize(textTelaLogin[4], 0.142333, 0.874073);
	TextDrawTextSize(textTelaLogin[4], 267.000000, 0.000000);
	TextDrawAlignment(textTelaLogin[4], 3);
	TextDrawColor(textTelaLogin[4], -1);
	TextDrawSetShadow(textTelaLogin[4], 0);
	TextDrawBackgroundColor(textTelaLogin[4], 255);
	TextDrawFont(textTelaLogin[4], 2);
	TextDrawSetProportional(textTelaLogin[4], 1);

	textTelaLogin[5] = TextDrawCreate(77.333259, 75.892761, "28~n~102");
	TextDrawLetterSize(textTelaLogin[5], 0.192666, 0.944592);
	TextDrawTextSize(textTelaLogin[5], 267.000000, 0.000000);
	TextDrawAlignment(textTelaLogin[5], 1);
	TextDrawColor(textTelaLogin[5], -2054781185);
	TextDrawSetShadow(textTelaLogin[5], 0);
	TextDrawBackgroundColor(textTelaLogin[5], 255);
	TextDrawFont(textTelaLogin[5], 2);
	TextDrawSetProportional(textTelaLogin[5], 1);

	textTelaLogin[6] = TextDrawCreate(15.666691, 66.800422, "=");
	TextDrawLetterSize(textTelaLogin[6], 5.727330, 0.525629);
	TextDrawAlignment(textTelaLogin[6], 1);
	TextDrawColor(textTelaLogin[6], -1);
	TextDrawSetShadow(textTelaLogin[6], 0);
	TextDrawBackgroundColor(textTelaLogin[6], 255);
	TextDrawFont(textTelaLogin[6], 0);
	TextDrawSetProportional(textTelaLogin[6], 1);

	textTelaLogin[7] = TextDrawCreate(35.699996, 35.192710, "Brasil Play Start");
	TextDrawLetterSize(textTelaLogin[7], 0.280333, 2.516741);
	TextDrawTextSize(textTelaLogin[7], 196.000000, 0.000000);
	TextDrawAlignment(textTelaLogin[7], 1);
	TextDrawColor(textTelaLogin[7], -555687425);
	TextDrawSetShadow(textTelaLogin[7], 0);
	TextDrawSetOutline(textTelaLogin[7], 1);
	TextDrawBackgroundColor(textTelaLogin[7], 202116351);
	TextDrawFont(textTelaLogin[7], 2);
	TextDrawSetProportional(textTelaLogin[7], 1);
	
	/* Texto em baixo apos Spawn */
	textLogo[0] = TextDrawCreate(0.000000, 438.000000, " Visite nosso forum     ~b~~h~|||~w~~h~www.brasilplaystart.com.br~b~~h~|||");
	TextDrawBackgroundColor(textLogo[0], 100);
	TextDrawFont(textLogo[0], 3);
	TextDrawLetterSize(textLogo[0], 0.339998, 0.899999);
	TextDrawColor(textLogo[0], 1347440895);
	TextDrawSetOutline(textLogo[0], 1);
	TextDrawSetProportional(textLogo[0], 1);
	TextDrawUseBox(textLogo[0], 1);
	TextDrawBoxColor(textLogo[0], 150);
	TextDrawTextSize(textLogo[0], 650.000000, 0.000000);
	TextDrawSetSelectable(textLogo[0], 0);

	textLogo[1] = TextDrawCreate(380.000000, 438.000000, "    visite nosso forum    versao: ~w~4.0"); // Mudar Servidor
	TextDrawBackgroundColor(textLogo[1], 100);
	TextDrawFont(textLogo[1], 3);
	TextDrawLetterSize(textLogo[1], 0.339998, 0.899999);
	TextDrawColor(textLogo[1], 1347440895);
	TextDrawSetOutline(textLogo[1], 1);
	TextDrawSetProportional(textLogo[1], 1);
	TextDrawSetSelectable(textLogo[1], 0);
}

