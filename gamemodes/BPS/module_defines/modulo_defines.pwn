/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2012 - 2016
                             Módulo: Defines
						 ==========================

\**--------------------------------------------------------------------------**/

#define pc(%1,%2)     			(%2)-(%2*%1/100)//Porcentagem
#define PICKTR                              2061
#define BIP                                 â€¢

#define         COLOR_ERROR             0xFC482CFF

#define PAYDAYS_NECESSARIOS 	(10)    		// Quantidade de paydays que precisa pegar até resetar
#define DAYS_RESET_PAYDAYS  	(7 * 86400)     // Tempo pra resetar os paydays (7 dias atuais)

/**	DEFINES CONF **/

#define 			ADMIN_CUSTOM_WALL				(1) 		// 0 - desativado | 1 - ativado
#define 			and								&&          // Separador || e && nas if/else
#define 			or								||          // Separador || e && nas if/else

/**	DIALOGS DEFINES	**/

#define				DIALOG_RADIO					4           // DIALOG RÁDIO PORTÁTIL (4 + 0)
#define 			DIALOG_CAIXA_ELETRONICO			172         // DIALOG RÁDIO PORTÁTIL (172 + 1)
#define 			DIALOG_CHAMADAS 				(20042)
#define 			DIALOG_CHAMADAS_DISCAR 			(20043)
#define				DIALOG_ANNOUNCES_ADMIN 			(20044)
#define 			DIALOG_ANNOUNCE_ADD 			(20045)
#define 			DIALOG_ANNOUNCE_ADDMSG 			(20046)
#define 			DIALOG_SEND_MESSAGES 			(20047)
#define 			DIALOG_RECEVIED_MESSAGES 		(20048)
#define 			DIALOG_SENDMESSAGE 				(20049)
#define 			DIALOG_SENDMESSAGE_TEXT 		(20050)
#define 			DIALOG_RECEVIED_CORREIO 		(20051)

/**	MAXIMO DEFINES **/

#define 			MAX_SOUNDS						50

/** DEFINES DE VALORES EM DINHEIRO **/

#define         	VALOR_ITEM_EASTEREGG            10000  			// Ganha $10.000 ao achar EasterEgg


#define Slot_Sniper         0
#define Slot_Planta         1
#define Slot_Pizza          1
#define Slot_Mochila        1
#define Slot_Explosivo      2
#define Slot_Maconha        2
#define Slot_Movel          2
#define Slot_Colete         3
#define Slot_Radio          4
#define Slot_Skate          4
#define Slot_Bone           5
#define Slot_Oculos         6
#define Slot_Relogio        7
#define Slot_Capacete       8
#define Slot_Bandana        9
#define Slot_Guitarra       0

/** ------------------------------------------------------------ **/

#define MAX_OBJ 800
#define tempodrogas             2//tempo em minutos para atualizar as plantaÃ§Ãµes de maconha
#define OBJCAPACETE 0
#define HaveCap(%0) pObject[%0][omodel] ? pObject[%0][omodel] : -1
#define max_money_limit       (2000000000)

#define C_AirBreak 				(1)
#define C_Speed             	(2)
#define C_Money             	(3)
#define C_StateHack           	(4)
#define C_Fly               	(5)
#define C_Weapon               	(6)
#define C_Colete               	(7)
#define C_FakeKill            	(8)
#define C_DV            		(9)
#define C_Joy            		(10)
#define C_Armas            		(11)
#define C_CS                    (12)

#define SetPlayerHoldingObject(%1,%2,%3,%4,%5,%6,%7,%8,%9) SetPlayerAttachedObject(%1,MAX_PLAYER_ATTACHED_OBJECTS-1,%2,%3,%4,%5,%6,%7,%8,%9)
#define StopPlayerHoldingObject(%1) RemovePlayerAttachedObject(%1,MAX_PLAYER_ATTACHED_OBJECTS-1)
#define IsPlayerHoldingObject(%1) IsPlayerAttachedObjectSlotUsed(%1,MAX_PLAYER_ATTACHED_OBJECTS-1)
#define ForPlayers(%1) for(new %1 = 0; %1 < 100; %1++) if(IsPlayerConnected(%1) && !IsPlayerNPC(%1))
#define barvaluef(%1,%2,%3) ((%1 - 6.0) + (((%2 + 6.0) - %1) * %3) / 100.0)

#define barvaluec(%1,%2,%3) ((%1 - 3.0) + (((%2 + 6.0) - %1) * %3) / 100.0)

#define OUTRO_MUNDO 			 128
#define SUB_MODERADOR            1
#define MODERADOR                2
#define AUXILIAR                 3
#define SUB_MASTER               4
#define MASTER                   1337
#define SUB_GERENTE              1338
#define GERENTE                  1339
#define SUB_DONO                 1340
#define DONO                     3001

#define RADIOMP3                         4723
#define NONE_CAR 						 9999
#define EVENTOC                          3423
#define TELEPORTE                        4324
#define cVotacao                         3235
#define cPergunta                        3234
#define TEAM_CYAN 					     1
#define DIALOG_TRANSFERIR 				 176
#define DIALOG_RANGE 					 1264
#define DialogCasaGPS 					 1982
#define DialogEmpresaGPS 				 1983
#define PegandoEmpresaTH 				 1984
#define PegandoMiniEmpresaTH 			 1985
#define SPAM_MAX_MSGS 					 6
#define SPAM_TIMELIMIT 				     3
#define MAX_INTEGRANTE_NOMES      		 35
#define DIALOG_INFO 				     167
#define DIALOG_ALUGAR 				     1212
#define DIALOG_ALUGAR2 				     1213
#define PEGARMAFIA 				         1741
#define Controle 						 TogglePlayerControllable
#define CameraPos 					     SetPlayerCameraPos
#define dhitman 						 2424
#define CAIXINHA_VG 				     1276
#define char 						     255
#define SlotAKM4 				         1
#define DIALOG_ANUNCIO 					 168
#define AFK_TIME 					     10
#define PICKUP_TYPE_NONE 				 0
#define PICKUP_TYPE_WEAPON 			     1
#define DIALOGID2 				         1389
#define SPECIAL_ACTION_PISSING2          68
#define KEY_HORN 						 2
#define MAX_TRUNK_SLOTS					 (5)
#define RefuelWait 						 5000
#define MAX_ZONE_NAME 					 28
#define TempoHospital                    (15)

#define MAX_CPS_CORRIDA         	50
#define MAX_PLAYERS_IN_CORRIDA  	50//Maximo de players que podem participar

#define SENSETIVE 0.42
#define MP 100

#define HOLDING(%0) \
	((newkeys & (%0)) == (%0))

#define MAX_PREGOS 8
#define MAX_BARREIRAS 80

#define W_Velocidade        15
#define W_Damage            25
#define V_Damage            650.0

#define CHECKPOINT_Nenhum                0


#define ELEVATOR_SPEED      (5.0)   // Movement speed of the elevator.
#define DOORS_SPEED         (5.0)   // Movement speed of the doors.
#define ELEVATOR_WAIT_TIME  (5000)  // Time in ms that the elevator will wait in each floor before continuing with the queue.
									// Be sure to give enough time for doors to open.
//-------------------------------------------------------


#define BODY_PART_TORSO 	3
#define BODY_PART_GROIN 	4
#define BODY_PART_LEFT_ARM 	5
#define BODY_PART_RIGHT_ARM 6
#define BODY_PART_LEFT_LEG 	7
#define BODY_PART_RIGHT_LEG 8
#define BODY_PART_HEAD 		9

#define DIALOG_ID           (4785)          // Dialog do Elevador

#define X_DOOR_CLOSED       (1786.627685)
#define X_DOOR_R_OPENED     (1785.027685)
#define X_DOOR_L_OPENED     (1788.227685)
#define GROUND_Z_COORD      (14.511476)
#define ELEVATOR_OFFSET     (0.059523)


new FormString[256];
#define fMessage(%1,%2,%3,%4) \
		format(FormString,sizeof(FormString),%3,%4),\
		SendClientMessage(%1,%2,FormString)

#define SendRaceMessage(%1); \
		foreach(new i : Player) { if(PlayerInCorrida[i]) SendClientMessage(i,COLOR_YELLOW2,%1);}
		
		
		
		
#define			PRICE_ORGAO_CABECA          3000000         // + Preço de vender cabeça no mercado negro (Sequestro)
#define			PRICE_ORGAO_TRONCO          4500000         // + Preço de vender tronco no mercado negro (Sequestro)
#define			PRICE_ORGAO_PERNA           1500000         // + Preço de vender perna no mercado negro (Sequestro)
#define			PRICE_ORGAO_BRACO           1500000         // + Preço de vender braço no mercado negro (Sequestro)

#define			PRICE_BEBER_CERVEJA         15 		        // - Preço de beber cerveja (/beber)
#define         PRICE_BEBER_VODKA           10				// - Preço de beber vodka (/beber)
#define         PRICE_BEBER_WHISKY          25              // - Preço de beber whisky (/beber)
#define         PRICE_BEBER_COCA            10              // - Preço de beber coca-cola (/beber)
#define         PRICE_BEBER_AGUA            5               // - Preço de beber água (/beber)

#define         PRICE_ENVIAR_SMS            50              // - Preço ao enviar um (/sms)

#define         PRICE_UP_SOCIOCOMUM         1500000         // + Preço ganha ao ativar sócio comum (/menu)
#define         PRICE_UP_SOCIOPOWER         3000000         // + Preço ganha ao ativar sócio power (/menu)
#define         PRICE_UP_SOCIOSUPREME       8000000         // + Preço ganha ao ativar sócio supreme (/menu)
#define         PRICE_UP_SOCIOEXTREME       20000000        // + Preço ganha ao ativar sócio extreme (/menu)

#define         PRICE_INICIO_NOVATO         100000          // + Preço ganha ao criar conta no servidor

#define         PRICE_CAMINHAO_I            50000           // - Preço ao alugar caminhão de caminhoneiro (modelo: 403)
#define         PRICE_CAMINHAO_II           40000           // - Preço ao alugar caminhão de caminhoneiro (modelo: 514)
#define         PRICE_CAMINHAO_III          30000           // - Preço ao alugar caminhão de caminhoneiro (modelo: 515)

#define         PRICE_VEHICLE_PATIO         5000            // - Preço para retirar veículo do pátio



























