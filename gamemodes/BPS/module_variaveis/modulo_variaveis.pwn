

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Modulo: Variáveis
						|    ____  |  |   |        \_____    /                          Última modificação: 03/08/2018
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Scripter atual da GameMode)
						|_________/   |___|        \_________/                                  Linhas: 109


		____________________________________________________________________________________________________________________________________________*/


#if ADMIN_CUSTOM_WALL == 1
	stock PlayerText3D:playerAdminWall[MAX_PLAYERS][MAX_PLAYERS];
#endif

new
	year,
	month,
	day,
	hour,
	minute,
	second,
	SenhaAdministracao[129],
	ObjectExplosao,
	pickDoacao,
	CPsLanchonetes[3],
	CPsBar[5],
	AreaCofre
;

new bool:
	ExplodindoPorta
;

// Menu Tunar
new
	 Menu:TuningMenu,
	 Menu:TuningMenu1,
	 Menu:Paintjobs,
	 Menu:Colors,
	 Menu:Colors1,
	 Menu:Exhausts,
	 Menu:Frontbumper,
	 Menu:Rearbumper,
	 Menu:Roof,
	 Menu:Spoilers,
	 Menu:Sideskirts,
	 Menu:Bullbars,
	 Menu:Wheels,
	 Menu:Wheels1,
	 Menu:Carstereo,
	 Menu:Hydraulics,
	 Menu:Nitro,
	 Menu:Neon,
	 Menu:Xenon
;

/* --------------------  Veículos do Servidor -------------------- */

new CarrosCivil[8];         // Organização: [0] Cívil
new CarrosPM[23]; 			// Organização: [1] Policia Militar
new CarrosROTA[25]; 		// Organização: [2] R.O.T.A
new CarrosCOFEB[30]; 		// Organização: [3] Exército
new CarrosAztecas[12];      // Organização: [5] Los Aztecas
new CarrosGoverno[12];      // Organização: [7] Governo
new CarrosHitman[11];       // Organização: [8] Hitmans
new CarrosReporter[10];     // Organização: [9] Reporteres
new CarrosPF[16];           // Organização: [11] Polícia Federal
new StrongsCar[2];          // Organização: [11] Polícia Federal (Carros forte)
new CarrosBratva[13];       // Organização: [12] Máfia Bratva
new CarrosGroove[12];       // Organização: [14] Groove Street
new CarrosAnarchy[18];		// Organização: [25] Sons Of Anarchy
new CarrosWarlock[18];      // Organização: [28] Mayans MC
new CarrosPR[18];           // Organização: [33] Policia Civil
new CarrosBAFEF[25];        // Organização: [34] B.A.F.E.F
new CarrosFARC[18];
new CarrosEI[18];
new CarrosBallas[10];
new CarrosVagos[11];
new CarrosPCC[11];
new CarrosTriad[11];
new CarrosYakuza[12];
new CarrosCosa[12];
new CarrosLixeiros[10];
new CarrosDetran[18];
new CorreiosCar[2];

/* --------------------------------------------------------------- */
