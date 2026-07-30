/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
     					  Módulo: Player variaveis
						 ==========================

\**--------------------------------------------------------------------------**/

#define             MAX_EMPREGOS            50

enum pInfo
{
	ORM:ORM_ID,
	pID,
	pKey[65],
	pFuncao[155],
	pLevel,
	pActualCarro,
	pAdmin,
	pLocutor,
	pSkill[MAX_EMPREGOS],
	bool:pPacifico,
	bool:pAutoCaixinha,
	pAgendado,
	pTitulo,
	pTituloText[75],
	pTimerTuto,
	bool:pHospital,
	bool:ComExplosivo,
	bool:pGalao,
	bool:pIsqueiro,
	bool:pPatins,
	bool:pObservacao,
	bool:segurandoRadio,
	bool:pChatNoob,
	bool:pTraining,
	bool:pTunning,
	bool:pTituloP,
	bool:pAnuncioP,
	pSalario,
	pServidor,
	pBanCadeia,
	pLimparPrisoes,
	pToggleNoob,
	pBolsaFamilia,
	pRoubou,
	pMatouSniper,
	pTimerBalao,
	pAllowWeapons,
	pTempoHospital,
	pHitSound[2],
	pMultas,
	pPegouVIP,
	pTempoAgendado,
	pAdminAgendou[64],
	pMotivoAgendou[128],
	pSERIAL[256],
	pEmail[74],
	pFreeId,
	pContratado,
	pMinhasApreensoes,
	pMorteSuspeito,
	pContratos,
	pCigarros,
	pPC,
	pLastContrato,
	pDest[75],
	pDiaBanTemp,
	pMesBanTemp,
	pAnoBanTemp,
	pDataBanTemp,
	pExplosivos,
	pSafeExplosivos,
	pTrocaNick,
	pFlood,
	pFloodTimes,
	pHelper,
	pCarTime,
	pVIP,
	pPVIP,
	pOuros,
	pAgroSkill,
	pJackSkill,
	pModel,
	pChar,
	pGrampo,
	gPupgrade,
	pConnectTime,
	pReg,
	pSex,
	pAge,
	pCidade,
	pMuted,
	pExp,
	pCash,
	pCashVip,
	pConta,
	pCrimes,
	pKills,
	pDiasvip,
	pDiaVIP,
	pMesVIP,
	pAnoVIP,
	pDeaths,
	pPhoneBook,
	pLottoNr,
	pEmprego,
	pEmprego2,
	pHeadValue,
	pHeadValueT,
	pHeadRespect,
	pHeadRespectT,
	pJailed,
	pPhousekey,
	pJailTime,
	pMats,
	produtosMateriais,
	pDrogas,
	pDrogas2,
	pDrogas3,
	pLider,
	pMembro,
	pCargo,
	pSkin,
	pSkinServico,
	pFerSkill,
	pDetSkill,
	pSexSkill,
	pBoxSkill,
	pAdvogadoSkill,
	pMechSkill,
	pNewsSkill,
	pDrogasSkill,
	pCarSkill,
	bool:pChatVip,
	bool:pChatMorro,
	Float:pSHealth,
	Float:pSArmour,
	Float:pRestoreLife,
	pInt,
	pCapacete,
	pLocal,
	numeroCelular,
	pDrunkLevelLast,
	pFPS,
	pArenaKills,
	pArenaKillsRod,
	pArenaDuel,
	pFishes,
	pBiggestFish,
	pFishSkill,
	pFishLic,
    Float:pFome,
    Float:pSede,
	pGunLic,
	pBalaoLic,
	pPayDay,
	pTut,
	pWarns,
	pMarried,
	pRequestingBackup,
	pMarriedTo[64],
	pSpawn,
	pSafeDrogas,
	pSafeDrogas2,
	pSafeDrogas3,
	psMats,
	pPixador,
	pLuta,
	bool:pAjustado,
	bool:pHAjustado,
	pCreditos,
	pLaastLogin[255],
	pLoginDiario[255],
	pCheckInfoOrg,
	pCaixinha,
	pCaixinha2,
	pBanTemp,
	pBan,
	pAtividade[366],
	// Avaliação administrativa
	pNotas,
	pNotasTotal,
	// Ganhar pontos de melhorias
	pPaydayMelhorias,
	pPrisaoAdmin,
	pLimparb,
	QuantidadeBan,
	// Configurações do conselho
	bool:pHidePar,
	// Banco filiado
	pBancoFiliado,
	// Informações da prisão
	pPrisaoData[255],
	pRespPrisao[255],
	pMotivoPrisao[255],
	orgPrendeu,
	// Imobiliária ou governo
	real_state,
	// Casa Atual
	casa_atual,
};
enum pCrime
{
	pBplayer[55],
	pAccusing[55],
	pAccusedof[55],
	pVictim[55],
};

enum pDanoEnum
{
	bool: danoKilled,
	danoDamager,
	danoWeapon,
	danoBodypart,
	danoTime,
	danoLast,
	danoTimer,
	Text3D:danoText,
}
new DanoInfo[MAX_PLAYERS][pDanoEnum];

new PlayerInfo[MAX_PLAYERS][pInfo];

enum bpsInfoEnum
{
	Tels[20],
 	pTels,
	ArmaLoja[52],
};
new BPSInfo[MAX_PLAYERS][bpsInfoEnum];

enum saveEnum
{
	Float:lastPos[4],
	lastInterior,
	lastVirtual,
	lastHouseEntered,
	lastStoreEntered,
};

new LastPosInfo[MAX_PLAYERS][saveEnum];
new InfoPlayers[MAX_PLAYERS][MAX_PLAYERS];
new pmodelid[MAX_PLAYERS];
new WantedPoints[MAX_PLAYERS];
new bool:pmorto[MAX_PLAYERS];
new CP[MAX_PLAYERS];
new GoChase[MAX_PLAYERS];
new giveplayerid;
new EmpregoDuty[MAX_PLAYERS];
new RegistrationStep[MAX_PLAYERS];
new NoFuel[MAX_PLAYERS];
new DivorceOffer[MAX_PLAYERS];
new MarriageCeremoney[MAX_PLAYERS];
new ProposeOffer[MAX_PLAYERS];
new ProposedTo[MAX_PLAYERS];
new GotProposedBy[MAX_PLAYERS];
new MarryWitness[MAX_PLAYERS];
new MarryWitnessOffer[MAX_PLAYERS];
new TicketOffer[MAX_PLAYERS];
new TicketMoney[MAX_PLAYERS];
new KissOffer[MAX_PLAYERS];
new MercOffer[MAX_PLAYERS];
new MercMoney[MAX_PLAYERS];
new PlayerStoned[MAX_PLAYERS];
new FishCornt[MAX_PLAYERS];
new GotHit[MAX_PLAYERS];
new GotTri[MAX_PLAYERS];
new GetChased[MAX_PLAYERS];
new ConnectedToPC[MAX_PLAYERS];
new PlayerTied[MAX_PLAYERS];
new PlayerCuffed[MAX_PLAYERS];
new PlayerCuffedTime[MAX_PLAYERS];
new LiveOffer[MAX_PLAYERS];
new valorLiveOffer[MAX_PLAYERS]; //////////////////////////
new TalkingLive[MAX_PLAYERS];
new GettingEmprego[MAX_PLAYERS];
new Condom[MAX_PLAYERS];
new DrugOffer[MAX_PLAYERS];
new DrugPrice[MAX_PLAYERS];
new DrugGram[MAX_PLAYERS];
new OnDuty[MAX_PLAYERS];
new gPlayerCheckpointStatus[MAX_PLAYERS];
new gNoticias[MAX_PLAYERS];
new Chat_Organizacao[MAX_PLAYERS];
new BigEar[MAX_PLAYERS];
new PhoneOnline[MAX_PLAYERS];
new gDice[MAX_PLAYERS];
new DMSystem[MAX_PLAYERS][MAX_PLAYERS];
new MercenarioCall = 999;
new MercenarioCallTime[MAX_PLAYERS];
new MercenarioAccepted[MAX_PLAYERS];
new PlayerCrime[MAX_PLAYERS][pCrime];
new PlayerText:TextTeste[MAX_PLAYERS][4];   // USANDO (Auto escola)
new InTeste[MAX_PLAYERS];                   // USANDO (Auto escola)
new TempoTeste[MAX_PLAYERS];                // USANDO (Auto escola)
new AtualCP[MAX_PLAYERS];                   // USANDO

new bool:
	playerLogado[MAX_PLAYERS],                  // O jogador está logado ou não no servidor
	atendimentoFarmacia[MAX_PLAYERS],           // Variável que indica se o jogador está sendo atendido na farmácia ou não
	modoAdminTrabalho[MAX_PLAYERS],             // Variável que indica se o administrador está em modo trabalho
	modoHelperAjuda[MAX_PLAYERS],				// Variável que indica se o Helper está em modo ajuda
	modoAdminSecreto[MAX_PLAYERS]               // Variável que indica se o administrador está de modo secreto
;
