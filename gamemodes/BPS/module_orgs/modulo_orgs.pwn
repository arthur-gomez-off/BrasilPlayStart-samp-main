/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Orgs
						 ==========================

\**--------------------------------------------------------------------------**/


#define             ID_ORG_GOVERNO          7

new gastosGoverno[5],
	ganhosGoverno[9];

/*--------------------------------------------------------------------------*/

new OrgCofre[MAX_PLAYERS];

enum CofreInfo
{
	orgVIP,
	orgVIPDate,
	DiaLider,
	orgDinheiro,
	Materiais,
	Maconha,
	Cocaina,
	Crack,
	dMaconha,
	modeloArma[9],
	municaoArma[9],
	bool:ArmaLoja[31],
	cMaconha,
	cMateriais,
	mMateriais,
	mMaconha,
	salarioc1,
	salarioc2,
	salarioc3,
	salarioc4,
	salarioc5,
	salariolider,
};
enum Oinfo
{
	Lider[75],
	SubLider[75],
	SubLider2[75],
	Membro1[75],
	Membro2[75],
	Membro3[75],
	Membro4[75],
	Membro5[75],
	Membro6[75],
	Membro7[75],
	Membro8[75],
	Membro9[75],
	Membro10[75],
	Membro11[75],
	Membro12[75],
	Membro13[75],
	Membro14[75],
	Membro15[75],
	Membro16[75],
	Membro17[75],
	Membro18[75],
	Membro19[75],
	Membro20[75],
	Membro21[75],
	Membro22[75],
	Membro23[75],
	Membro24[75],
	Membro25[75],
	Membro26[75],
	Membro27[75],
	Membro28[75],
	Membro29[75],
	Membro30[75],

	UL_Lider[128],
	UL_SubLider[128],
	UL_SubLider2[128],
	UL_Membro1[128],
	UL_Membro2[128],
	UL_Membro3[128],
	UL_Membro4[128],
	UL_Membro5[128],
	UL_Membro6[128],
	UL_Membro7[128],
	UL_Membro8[128],
	UL_Membro9[128],
	UL_Membro10[128],
	UL_Membro11[128],
	UL_Membro12[128],
	UL_Membro13[128],
	UL_Membro14[128],
	UL_Membro15[128],
	UL_Membro16[128],
	UL_Membro17[128],
	UL_Membro18[128],
	UL_Membro19[128],
	UL_Membro20[128],
	UL_Membro21[128],
	UL_Membro22[128],
	UL_Membro23[128],
	UL_Membro24[128],
	UL_Membro25[128],
	UL_Membro26[128],
	UL_Membro27[128],
	UL_Membro28[128],
	UL_Membro29[128],
	UL_Membro30[128],
};

new InfoOrg[MAX_ORGS][Oinfo];
new CofreOrg[MAX_ORGS][CofreInfo];
new pCofreOrg[MAX_PLAYERS];

//-----------------------------------------

serverCallback: load_CofreOrg()
{
	new arquivo[64];
	new orgID = 1;

	while (orgID < sizeof(CofreOrg))
	{
		format(arquivo, sizeof(arquivo), Pasta_CofreOrg, orgID);

		CofreOrg[orgID][orgVIP] 		= DOF2_GetInt(arquivo, "orgVIP");
		CofreOrg[orgID][orgVIPDate] 	= DOF2_GetInt(arquivo, "orgVIPDate");
		CofreOrg[orgID][DiaLider] 		= DOF2_GetInt(arquivo, "DiaLider");
		CofreOrg[orgID][orgDinheiro] 	= DOF2_GetInt(arquivo, "Dinheiro");
		CofreOrg[orgID][Materiais] 		= DOF2_GetInt(arquivo, "Materiais");
		CofreOrg[orgID][Maconha] 		= DOF2_GetInt(arquivo, "Maconha");
		CofreOrg[orgID][Cocaina] 		= DOF2_GetInt(arquivo, "Cocaina");
		CofreOrg[orgID][Crack] 			= DOF2_GetInt(arquivo, "Crack");
		CofreOrg[orgID][dMaconha] 		= DOF2_GetInt(arquivo, "DarMaconha");
		CofreOrg[orgID][cMaconha] 		= DOF2_GetInt(arquivo, "ComMaconha");
		CofreOrg[orgID][cMateriais] 	= DOF2_GetInt(arquivo, "ComMateriais");
		CofreOrg[orgID][mMaconha] 		= DOF2_GetInt(arquivo, "PagMaconha");
		CofreOrg[orgID][mMateriais] 	= DOF2_GetInt(arquivo, "PagMateriais");

		CofreOrg[orgID][modeloArma][0] 	= DOF2_GetInt(arquivo, "modeloArma0");
		CofreOrg[orgID][modeloArma][1] 	= DOF2_GetInt(arquivo, "modeloArma1");
		CofreOrg[orgID][modeloArma][2] 	= DOF2_GetInt(arquivo, "modeloArma2");
		CofreOrg[orgID][modeloArma][3] 	= DOF2_GetInt(arquivo, "modeloArma3");
		CofreOrg[orgID][modeloArma][4] 	= DOF2_GetInt(arquivo, "modeloArma4");
		CofreOrg[orgID][modeloArma][5] 	= DOF2_GetInt(arquivo, "modeloArma5");
		CofreOrg[orgID][modeloArma][6] 	= DOF2_GetInt(arquivo, "modeloArma6");
		CofreOrg[orgID][modeloArma][7] 	= DOF2_GetInt(arquivo, "modeloArma7");

		CofreOrg[orgID][municaoArma][0] = DOF2_GetInt(arquivo, "municaoArma0");
		CofreOrg[orgID][municaoArma][1] = DOF2_GetInt(arquivo, "municaoArma1");
		CofreOrg[orgID][municaoArma][2] = DOF2_GetInt(arquivo, "municaoArma2");
		CofreOrg[orgID][municaoArma][3] = DOF2_GetInt(arquivo, "municaoArma3");
		CofreOrg[orgID][municaoArma][4] = DOF2_GetInt(arquivo, "municaoArma4");
		CofreOrg[orgID][municaoArma][5] = DOF2_GetInt(arquivo, "municaoArma5");
		CofreOrg[orgID][municaoArma][6] = DOF2_GetInt(arquivo, "municaoArma6");
		CofreOrg[orgID][municaoArma][7] = DOF2_GetInt(arquivo, "municaoArma7");

		CofreOrg[orgID][ArmaLoja][0] = DOF2_GetBool(arquivo, "ArmaLoja0");
		CofreOrg[orgID][ArmaLoja][1] = DOF2_GetBool(arquivo, "ArmaLoja1");
		CofreOrg[orgID][ArmaLoja][2] = DOF2_GetBool(arquivo, "ArmaLoja2");
		CofreOrg[orgID][ArmaLoja][3] = DOF2_GetBool(arquivo, "ArmaLoja3");
		CofreOrg[orgID][ArmaLoja][4] = DOF2_GetBool(arquivo, "ArmaLoja4");
		CofreOrg[orgID][ArmaLoja][5] = DOF2_GetBool(arquivo, "ArmaLoja5");
		CofreOrg[orgID][ArmaLoja][6] = DOF2_GetBool(arquivo, "ArmaLoja6");
		CofreOrg[orgID][ArmaLoja][7] = DOF2_GetBool(arquivo, "ArmaLoja7");
		CofreOrg[orgID][ArmaLoja][8] = DOF2_GetBool(arquivo, "ArmaLoja8");
		CofreOrg[orgID][ArmaLoja][9] = DOF2_GetBool(arquivo, "ArmaLoja9");
		CofreOrg[orgID][ArmaLoja][10] = DOF2_GetBool(arquivo, "ArmaLoja10");
		CofreOrg[orgID][ArmaLoja][11] = DOF2_GetBool(arquivo, "ArmaLoja11");
		CofreOrg[orgID][ArmaLoja][12] = DOF2_GetBool(arquivo, "ArmaLoja12");
		CofreOrg[orgID][ArmaLoja][13] = DOF2_GetBool(arquivo, "ArmaLoja13");
		CofreOrg[orgID][ArmaLoja][14] = DOF2_GetBool(arquivo, "ArmaLoja14");
		CofreOrg[orgID][ArmaLoja][15] = DOF2_GetBool(arquivo, "ArmaLoja15");
		CofreOrg[orgID][ArmaLoja][16] = DOF2_GetBool(arquivo, "ArmaLoja16");
		CofreOrg[orgID][ArmaLoja][17] = DOF2_GetBool(arquivo, "ArmaLoja17");
		CofreOrg[orgID][ArmaLoja][18] = DOF2_GetBool(arquivo, "ArmaLoja18");
		CofreOrg[orgID][ArmaLoja][19] = DOF2_GetBool(arquivo, "ArmaLoja19");
		CofreOrg[orgID][ArmaLoja][20] = DOF2_GetBool(arquivo, "ArmaLoja20");
		CofreOrg[orgID][ArmaLoja][21] = DOF2_GetBool(arquivo, "ArmaLoja21");
		CofreOrg[orgID][ArmaLoja][22] = DOF2_GetBool(arquivo, "ArmaLoja22");
		CofreOrg[orgID][ArmaLoja][23] = DOF2_GetBool(arquivo, "ArmaLoja23");
		CofreOrg[orgID][ArmaLoja][24] = DOF2_GetBool(arquivo, "ArmaLoja24");
		CofreOrg[orgID][ArmaLoja][25] = DOF2_GetBool(arquivo, "ArmaLoja25");
		CofreOrg[orgID][ArmaLoja][26] = DOF2_GetBool(arquivo, "ArmaLoja26");
		CofreOrg[orgID][ArmaLoja][27] = DOF2_GetBool(arquivo, "ArmaLoja27");
		CofreOrg[orgID][ArmaLoja][28] = DOF2_GetBool(arquivo, "ArmaLoja28");
		CofreOrg[orgID][ArmaLoja][29] = DOF2_GetBool(arquivo, "ArmaLoja29");
		CofreOrg[orgID][ArmaLoja][30] = DOF2_GetBool(arquivo, "ArmaLoja30");

		orgID ++;
	}

	return orgID;
}

serverCallback:LoadSalarioOrg()
{
	new arquivo[64];
	new idorg = 1;
	
	while (idorg < sizeof(CofreOrg))
	{
		format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);
		CofreOrg[idorg][salarioc1] = DOF2_GetInt(arquivo,"SalarioCargo1");
		CofreOrg[idorg][salarioc2] = DOF2_GetInt(arquivo,"SalarioCargo2");
		CofreOrg[idorg][salarioc3] = DOF2_GetInt(arquivo,"SalarioCargo3");
		CofreOrg[idorg][salarioc4] = DOF2_GetInt(arquivo,"SalarioCargo4");
		CofreOrg[idorg][salarioc5] = DOF2_GetInt(arquivo,"SalarioCargo5");
		CofreOrg[idorg][salariolider] = DOF2_GetInt(arquivo,"SalarioLider");
		idorg ++;
	}
	return true;
}

stock saveOrg(idx)
{
	new arquivo[75];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idx);
	DOF2_SetInt(arquivo,"orgVIP",CofreOrg[idx][orgVIP]);
	DOF2_SetInt(arquivo,"orgVIPDate",CofreOrg[idx][orgVIPDate]);
	DOF2_SetInt(arquivo,"Dinheiro",CofreOrg[idx][orgDinheiro]);
	DOF2_SetInt(arquivo,"Materiais",CofreOrg[idx][Materiais]);
	DOF2_SetInt(arquivo,"Maconha",CofreOrg[idx][Maconha]);
	DOF2_SetInt(arquivo,"Cocaina",CofreOrg[idx][Cocaina]);
	DOF2_SetInt(arquivo,"Crack",CofreOrg[idx][Crack]);
	DOF2_SetInt(arquivo,"DarMaconha",CofreOrg[idx][dMaconha]);
	DOF2_SetInt(arquivo,"ComMaconha",CofreOrg[idx][cMaconha]);
	DOF2_SetInt(arquivo,"ComMateriais",CofreOrg[idx][cMateriais]);
	DOF2_SetInt(arquivo,"PagMaconha",CofreOrg[idx][mMaconha]);
	DOF2_SetInt(arquivo,"PagMateriais",CofreOrg[idx][mMateriais]);
	DOF2_SetInt(arquivo,"DiaLider",CofreOrg[idx][DiaLider]);

    DOF2_SetInt(arquivo, "modeloArma0", CofreOrg[idx][modeloArma][0]);
    DOF2_SetInt(arquivo, "modeloArma1", CofreOrg[idx][modeloArma][1]);
    DOF2_SetInt(arquivo, "modeloArma2", CofreOrg[idx][modeloArma][2]);
    DOF2_SetInt(arquivo, "modeloArma3", CofreOrg[idx][modeloArma][3]);
    DOF2_SetInt(arquivo, "modeloArma4", CofreOrg[idx][modeloArma][4]);
    DOF2_SetInt(arquivo, "modeloArma5", CofreOrg[idx][modeloArma][5]);
    DOF2_SetInt(arquivo, "modeloArma6", CofreOrg[idx][modeloArma][6]);
    DOF2_SetInt(arquivo, "modeloArma7", CofreOrg[idx][modeloArma][7]);

    DOF2_SetInt(arquivo, "municaoArma0", CofreOrg[idx][municaoArma][0]);
	DOF2_SetInt(arquivo, "municaoArma1", CofreOrg[idx][municaoArma][1]);
	DOF2_SetInt(arquivo, "municaoArma2", CofreOrg[idx][municaoArma][2]);
	DOF2_SetInt(arquivo, "municaoArma3", CofreOrg[idx][municaoArma][3]);
	DOF2_SetInt(arquivo, "municaoArma4", CofreOrg[idx][municaoArma][4]);
	DOF2_SetInt(arquivo, "municaoArma5", CofreOrg[idx][municaoArma][5]);
	DOF2_SetInt(arquivo, "municaoArma6", CofreOrg[idx][municaoArma][6]);
	DOF2_SetInt(arquivo, "municaoArma7", CofreOrg[idx][municaoArma][7]);

	DOF2_SetBool(arquivo, "ArmaLoja0", CofreOrg[idx][ArmaLoja][0]);
	DOF2_SetBool(arquivo, "ArmaLoja1", CofreOrg[idx][ArmaLoja][1]);
	DOF2_SetBool(arquivo, "ArmaLoja2", CofreOrg[idx][ArmaLoja][2]);
	DOF2_SetBool(arquivo, "ArmaLoja3", CofreOrg[idx][ArmaLoja][3]);
	DOF2_SetBool(arquivo, "ArmaLoja4", CofreOrg[idx][ArmaLoja][4]);
	DOF2_SetBool(arquivo, "ArmaLoja5", CofreOrg[idx][ArmaLoja][5]);
	DOF2_SetBool(arquivo, "ArmaLoja6", CofreOrg[idx][ArmaLoja][6]);
	DOF2_SetBool(arquivo, "ArmaLoja7", CofreOrg[idx][ArmaLoja][7]);
	DOF2_SetBool(arquivo, "ArmaLoja8", CofreOrg[idx][ArmaLoja][8]);
	DOF2_SetBool(arquivo, "ArmaLoja9", CofreOrg[idx][ArmaLoja][9]);
	DOF2_SetBool(arquivo, "ArmaLoja10", CofreOrg[idx][ArmaLoja][10]);
	DOF2_SetBool(arquivo, "ArmaLoja11", CofreOrg[idx][ArmaLoja][11]);
	DOF2_SetBool(arquivo, "ArmaLoja12", CofreOrg[idx][ArmaLoja][12]);
	DOF2_SetBool(arquivo, "ArmaLoja13", CofreOrg[idx][ArmaLoja][13]);
	DOF2_SetBool(arquivo, "ArmaLoja14", CofreOrg[idx][ArmaLoja][14]);
	DOF2_SetBool(arquivo, "ArmaLoja15", CofreOrg[idx][ArmaLoja][15]);
	DOF2_SetBool(arquivo, "ArmaLoja16", CofreOrg[idx][ArmaLoja][16]);
	DOF2_SetBool(arquivo, "ArmaLoja17", CofreOrg[idx][ArmaLoja][17]);
	DOF2_SetBool(arquivo, "ArmaLoja18", CofreOrg[idx][ArmaLoja][18]);
	DOF2_SetBool(arquivo, "ArmaLoja19", CofreOrg[idx][ArmaLoja][19]);
	DOF2_SetBool(arquivo, "ArmaLoja20", CofreOrg[idx][ArmaLoja][20]);
	DOF2_SetBool(arquivo, "ArmaLoja21", CofreOrg[idx][ArmaLoja][21]);
	DOF2_SetBool(arquivo, "ArmaLoja22", CofreOrg[idx][ArmaLoja][22]);
	DOF2_SetBool(arquivo, "ArmaLoja23", CofreOrg[idx][ArmaLoja][23]);
	DOF2_SetBool(arquivo, "ArmaLoja24", CofreOrg[idx][ArmaLoja][24]);
	DOF2_SetBool(arquivo, "ArmaLoja25", CofreOrg[idx][ArmaLoja][25]);
	DOF2_SetBool(arquivo, "ArmaLoja26", CofreOrg[idx][ArmaLoja][26]);
	DOF2_SetBool(arquivo, "ArmaLoja27", CofreOrg[idx][ArmaLoja][27]);
	DOF2_SetBool(arquivo, "ArmaLoja28", CofreOrg[idx][ArmaLoja][28]);
	DOF2_SetBool(arquivo, "ArmaLoja29", CofreOrg[idx][ArmaLoja][29]);
	DOF2_SetBool(arquivo, "ArmaLoja30", CofreOrg[idx][ArmaLoja][30]);

	DOF2_SaveFile();
}

stock dSalvarMaconha(org,valor)
{
	CofreOrg[org][dMaconha] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"DarMaconha",CofreOrg[org][dMaconha]);
	DOF2_SaveFile();
	return true;
}

stock DepositarMaconhaOrg(org,valor)
{
	new antes = CofreOrg[org][Maconha];
	CofreOrg[org][Maconha] = antes+valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Maconha",CofreOrg[org][Maconha]);
	DOF2_SaveFile();
	return true;
}

stock SacarMaconhaOrg(org,valor)
{
	new antes = CofreOrg[org][Maconha];
	CofreOrg[org][Maconha] = antes-valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Maconha",CofreOrg[org][Maconha]);
	DOF2_SaveFile();
	return true;
}

stock DepositarCocainaOrg(org,valor)
{
	new antes = CofreOrg[org][Cocaina];
	CofreOrg[org][Cocaina] = antes+valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Cocaina",CofreOrg[org][Cocaina]);
	DOF2_SaveFile();
	return true;
}

stock SacarCocainaOrg(org,valor)
{
	new antes = CofreOrg[org][Cocaina];
	CofreOrg[org][Cocaina] = antes-valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Cocaina",CofreOrg[org][Cocaina]);
	DOF2_SaveFile();
	return true;
}

stock DepositarCrackOrg(org,valor)
{
	new antes = CofreOrg[org][Crack];
	CofreOrg[org][Crack] = antes+valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Crack",CofreOrg[org][Crack]);
	DOF2_SaveFile();
	return true;
}

stock SacarCrackOrg(org,valor)
{
	new antes = CofreOrg[org][Crack];
	CofreOrg[org][Crack] = antes-valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"Crack",CofreOrg[org][Crack]);
	DOF2_SaveFile();
	return true;
}

stock SalvarmMaconha(org,valor)
{
	CofreOrg[org][mMaconha] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"PagMaconha",CofreOrg[org][mMaconha]);
	return true;
}

stock SalvarcMaconha(org,valor)
{
	CofreOrg[org][cMaconha] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"ComMaconha",CofreOrg[org][cMaconha]);
	DOF2_SaveFile();
	return true;
}

stock DefinirSalarioc1(org,valor)
{
	CofreOrg[org][salarioc1] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioCargo1",CofreOrg[org][salarioc1]);
	DOF2_SaveFile();
	return true;
}
stock DefinirSalarioc2(org,valor)
{
	CofreOrg[org][salarioc2] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioCargo2",CofreOrg[org][salarioc2]);
	DOF2_SaveFile();
	return true;
}
stock DefinirSalarioc3(org,valor)
{
	CofreOrg[org][salarioc3] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioCargo3",CofreOrg[org][salarioc3]);
	DOF2_SaveFile();
	return true;
}
stock DefinirSalarioc4(org,valor)
{
	CofreOrg[org][salarioc4] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioCargo4",CofreOrg[org][salarioc4]);
	DOF2_SaveFile();
	return true;
}
stock DefinirSalarioc5(org,valor)
{
	CofreOrg[org][salarioc5] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioCargo5",CofreOrg[org][salarioc5]);
	DOF2_SaveFile();
	return true;
}
stock DefinirSalarioc6(org,valor)
{
	CofreOrg[org][salariolider] = valor;
	new arquivo[64];
	format(arquivo, sizeof(arquivo), Pasta_CofreOrg,org);
	DOF2_SetInt(arquivo,"SalarioLider",CofreOrg[org][salariolider]);
	DOF2_SaveFile();
	return true;
}

stock MostrarMembrosOrg(playerid)
{
	new string[50];
  	MEGAString[0] = EOS;
  	new org = GetPlayerOrg(playerid);
	format(string,sizeof(string),"Lider:  %s\n",InfoOrg[org][Lider]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Sub-Lider:  %s\n\n",InfoOrg[org][SubLider]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Sub-Lider2:  %s\n\n",InfoOrg[org][SubLider2]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 1:  %s\n",InfoOrg[org][Membro1]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 2:  %s\n",InfoOrg[org][Membro2]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 3:  %s\n",InfoOrg[org][Membro3]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 4:  %s\n",InfoOrg[org][Membro4]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 5:  %s\n",InfoOrg[org][Membro5]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 6:  %s\n",InfoOrg[org][Membro6]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 7:  %s\n",InfoOrg[org][Membro7]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 8:  %s\n",InfoOrg[org][Membro8]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 9:  %s\n",InfoOrg[org][Membro9]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 10:  %s\n",InfoOrg[org][Membro10]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 11:  %s\n",InfoOrg[org][Membro11]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 12:  %s\n",InfoOrg[org][Membro12]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 13:  %s\n",InfoOrg[org][Membro13]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 14:  %s\n",InfoOrg[org][Membro14]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 15:  %s\n",InfoOrg[org][Membro15]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 16:  %s\n",InfoOrg[org][Membro16]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 17:  %s\n",InfoOrg[org][Membro17]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 18:  %s\n",InfoOrg[org][Membro18]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 19:  %s\n",InfoOrg[org][Membro19]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 20:  %s\n",InfoOrg[org][Membro20]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 21:  %s\n",InfoOrg[org][Membro21]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 22:  %s\n",InfoOrg[org][Membro22]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 23:  %s\n",InfoOrg[org][Membro23]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 24:  %s\n",InfoOrg[org][Membro24]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 25:  %s\n",InfoOrg[org][Membro25]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 26:  %s\n",InfoOrg[org][Membro26]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 27:  %s\n",InfoOrg[org][Membro27]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 28:  %s\n",InfoOrg[org][Membro28]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 29:  %s\n",InfoOrg[org][Membro29]);
	strcat(MEGAString,string);
	format(string,sizeof(string),"Vaga 30:  %s\n",InfoOrg[org][Membro30]);
	strcat(MEGAString,string);
	ShowPlayerDialog(playerid, 4505, DIALOG_STYLE_LIST, "Clique no nome para limpar", MEGAString, "Limpar", "Voltar");
	return true;
}

serverCallback:GetPlayerOrg(playerid)
{
	if (!IsPlayerConnected(playerid)) return false;
	
	new idorg;
	
	if (PlayerInfo[playerid][pLider] > 0)
	{
		idorg = PlayerInfo[playerid][pLider];
		return idorg;
	}
	if (PlayerInfo[playerid][pMembro] > 0)
	{
		idorg = PlayerInfo[playerid][pMembro];
		return idorg;
	}
	
	return false;
}

stock GetOrgMoney(idorg) return CofreOrg[idorg][orgDinheiro];

stock addOrgMoney(idorg, valor)
{
    if (idorg < 1 || idorg > MAX_ORGS) return false;

	if ((CofreOrg[idorg][orgDinheiro] + valor) > max_money_limit) return true;

	CofreOrg[idorg][orgDinheiro] += valor;

	if (idorg == ID_ORG_GOVERNO)
	{
		new string[128];
		
		format(string, sizeof(string), "O governo ganhou $%s no cofre: (Antes: $%s | Depois: $%s).", FormatGrana(valor), FormatGrana(GetOrgMoney(idorg) - valor), FormatGrana(GetOrgMoney(idorg)));
    	server_log("governo", string);
	}

	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo, "Dinheiro", CofreOrg[idorg][orgDinheiro]);

	DOF2_SaveFile();

	return true;
}

stock removeOrgMoney(idorg, valor)
{
    if (idorg < 1 || idorg > MAX_ORGS) return false;

    CofreOrg[idorg][orgDinheiro] -= valor;
	    
	if (idorg == ID_ORG_GOVERNO)
	{
	    new string[128];
	
		format(string, sizeof(string), "O governo gastou $%s do cofre: (Antes: $%s | Depois: $%s).", FormatGrana(valor), FormatGrana(GetOrgMoney(idorg) + valor), FormatGrana(GetOrgMoney(idorg)));
		server_log("governo", string);
	}
	
	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo, "Dinheiro", CofreOrg[idorg][orgDinheiro]);

	DOF2_SaveFile();

	return true;
}

serverCallback:pedido_MateriaisGramas(idorg, valor)
{
	CofreOrg[idorg][cMateriais] = valor;

	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo,"ComMateriais", CofreOrg[idorg][cMateriais]);

	DOF2_SaveFile();

	return true;
}

serverCallback:pedido_MateriaisPreco(idorg, valor)
{
	CofreOrg[idorg][mMateriais] = valor;

	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo,"PagMateriais", CofreOrg[idorg][mMateriais]);

	DOF2_SaveFile();

	return true;
}

serverCallback:vender_CofreOrgMat(playerid, idorg, valor)
{
    PlayerInfo[playerid][pMats] -= valor;
	PlayerInfo[playerid][pSalario] += (CofreOrg[idorg][mMateriais] * valor);
	removeOrgMoney(idorg, (CofreOrg[idorg][mMateriais] * valor));

	CofreOrg[idorg][Materiais] += valor;
	CofreOrg[idorg][cMateriais] -= valor;

	new arquivo[75];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo,"Materiais", CofreOrg[idorg][Materiais]);
	DOF2_SetInt(arquivo,"ComMateriais", CofreOrg[idorg][cMateriais]);
	DOF2_SetInt(arquivo,"PagMateriais", CofreOrg[idorg][mMateriais]);

	DOF2_SaveFile();

	return true;
}

serverCallback:depositar_CofreOrgMat(idorg, valor)
{
	CofreOrg[idorg][Materiais] += valor;

	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo,"Materiais", CofreOrg[idorg][Materiais]);

	DOF2_SaveFile();

	return true;
}

serverCallback:sacar_CofreOrgMat(idorg, valor)
{
	CofreOrg[idorg][Materiais] = valor;

	new arquivo[64];

	format(arquivo, sizeof(arquivo), Pasta_CofreOrg, idorg);

	DOF2_SetInt(arquivo,"Materiais", CofreOrg[idorg][Materiais]);

	DOF2_SaveFile();

	return true;
}

serverCallback:showDialogOrgVendas(playerid)
{
	if (!PlayerIsFabricanteMat(playerid)) return SendClientMessage(playerid, -1, "Você precias ser fabricante de drogas ou armas para acessar.");

	new string[128];
	MEGAString[0] = EOS;

	Controle(playerid, 1);

  	strcat(MEGAString, "Produto\tQuantidade\tValor que pagará\n");

	format(string, sizeof string, "{FFFFFF}Vender » {965302}Materiais\t{9C9C9C}%sg\t{5ED661}$%s por grama\n", FormatMoney(CofreOrg[OrgCofre[playerid]][cMateriais]), FormatGrana(CofreOrg[OrgCofre[playerid]][mMateriais]));
	strcat(MEGAString, string);
    format(string, sizeof string, "{FFFFFF}Vender » {3A853D}Maconha\t{9C9C9C}%sg\t{5ED661}$%s por grama\n", FormatMoney(CofreOrg[OrgCofre[playerid]][cMaconha]), FormatGrana(CofreOrg[OrgCofre[playerid]][mMaconha]));
	strcat(MEGAString, string);

	ShowPlayerDialog(playerid, 8901, DIALOG_STYLE_TABLIST_HEADERS, "{D53F35}Área de vendedores", MEGAString, "Prosseguir", "Retornar");

	return true;
}

// ---------------------------------------- Definições de armamento da organização ----------------------------------------

enum dArmamentoOrg
{
	Arma_None,
	Arma_BrassKnuckles,
	Arma_GolfClub,
	Arma_Nightstick,
	Arma_Knife,
	Arma_BaseballBat,
	Arma_Shovel,
	Arma_PoolCue,
	Arma_Katana,
	Arma_PurpleDildo,
	Arma_Cane,

	Arma_Extinguisher,
	Arma_Spraycan,
	Arma_Camera,

	Arma_9mm,
	Arma_Silenced9mm,
	Arma_DesertEagle,

	Arma_Shotgun,
	Arma_SawnoffShotgun,
	Arma_CombatShotgun,
	
	Arma_Ak47,
	Arma_M4,

	Arma_MicroSMG,
	Arma_MP5,
	Arma_Tec9,

	Arma_CountryRifle,
	Arma_SniperRifle,
	
	Arma_Grenade,
	Arma_TearGas,

	Arma_RPG,
	Arma_HSRocket,
}

enum ArmasOrgEnum
{
	Arma_Nome[128],
	Arma_Id,
	Arma_Custo,
}

new ArmasOrgInfo[][ArmasOrgEnum] =
{
	//	NOME       					ID							CUSTO
	{"{ABABA9}Soco",				Arma_None,					1},
	{"{ABABA9}Soco Inglês",			Arma_BrassKnuckles,			100000},
    {"{ABABA9}Taco de Golf",		Arma_GolfClub,				110000},
    {"{ABABA9}Cacetete",			Arma_Nightstick,			140000},
    {"{D6BC3C}Faca",				Arma_Knife,					800000},
    {"{ABABA9}Taco de Baisebol",	Arma_BaseballBat,			160000},
    {"{ABABA9}Pá",					Arma_Shovel,				130000},
    {"{ABABA9}Taco de Sinuca",		Arma_PoolCue,				150000},
    {"{D6BC3C}Katana",				Arma_Katana,				650000},
    {"{ABABA9}Dildo Roxo",			Arma_PurpleDildo,			105000},
    {"{ABABA9}Bengala",				Arma_Cane,					200000},

    {"{ABABA9}Extintor",			Arma_Extinguisher,			500000},
    {"{ABABA9}Spraycan",			Arma_Spraycan,				300000},
    {"{ABABA9}Câmera",				Arma_Camera,				100000},

    {"{ABABA9}9mm",					Arma_9mm,					250000},
    {"{D6BC3C}9mm c/Silenciador",	Arma_Silenced9mm,			300000},
    {"{ABABA9}Desert Eagle",		Arma_DesertEagle,			400000},

    {"{ABABA9}Shotgun",				Arma_Shotgun,				420000},
    {"{ABABA9}Sawnoff Shotgun",		Arma_SawnoffShotgun,		450000},
    {"{D6BC3C}Combat Shotgun",		Arma_CombatShotgun,			500000},
    
    {"{ABABA9}AK-47",				Arma_Ak47,					700000},
    {"{D6BC3C}M4",					Arma_M4,					900000},

    {"{ABABA9}Micro Uzi",			Arma_MicroSMG,				400000},
    {"{ABABA9}MP5",					Arma_MP5,					450000},
    {"{ABABA9}Tec-9",				Arma_Tec9,					400000},

    {"{ABABA9}Country Rifle",		Arma_CountryRifle,			410000},
    {"{ABABA9}Sniper Rifle",		Arma_SniperRifle,			550000},

    {"{D6BC3C}Granada",				Arma_Grenade,				600000},
    {"{D6BC3C}Granada de fumaça",	Arma_TearGas,				500000},

    {"{D6BC3C}RPG",					Arma_RPG,					800000},
    {"{D6BC3C}HS Rocket",			Arma_HSRocket,				900000}
};

new PlayerLojaOrgId[MAX_PLAYERS];

stock OnPlayerRequestBuyLojaOrg(playerid, itemid, custo)
{
	SetPVarInt(playerid, "ItemOrg", itemid);

	new string[128];

	MEGAString[0] = EOS;

	if (!CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][itemid])
	{
		format(string, sizeof string, "{75A06B}× Loja da Organização: {DBDCE0}Você está comprando a arma: {7D8084}%s\n\n", ArmasOrgInfo[itemid][Arma_Nome]);
		strcat(MEGAString, string);

		format(string, sizeof string, "{7D8084}Custo do item: {DBDCE0}$%s {75A06B}do cofre\n\n", FormatGrana(ArmasOrgInfo[itemid][Arma_Custo]));
		strcat(MEGAString, string);

		if ((CofreOrg[GetPlayerOrg(playerid)][orgDinheiro] - custo) >= 0)
		{
			format(string, sizeof string, "{7D8084}Dinheiro disponível no cofre: {DBDCE0}$%s\n", FormatGrana(CofreOrg[GetPlayerOrg(playerid)][orgDinheiro]));
			strcat(MEGAString, string);
			format(string, sizeof string, "{7D8084}Dinheiro no cofre após a compra: {DBDCE0}$%s\n\n", FormatGrana(CofreOrg[GetPlayerOrg(playerid)][orgDinheiro] - custo));
			strcat(MEGAString, string);
		} else {
			format(string, sizeof string, "{FF0000}A organização não tem dinheiro suficiente para a compra.\n\n");
			strcat(MEGAString, string);
		}

	    strcat(MEGAString, "{FFFFFF}Para concluir a compra, digite {00FF00}a quantidade de munição{DBDCE0} (ao equipar)\n\n");

		strcat(MEGAString, "{FF6347}Observação: {7D8084}Não reembolsamos valores se você se arrepender da compra.\n");
	} else {
		format(string, sizeof string, "{75A06B}× Loja da Organização: {DBDCE0}Você está setando a arma: {7D8084}%s\n\n", ArmasOrgInfo[itemid][Arma_Nome]);
		strcat(MEGAString, string);

		format(string, sizeof string, "{7D8084}Todos os membros será equipados com ela ao equipar!\n\n", FormatGrana(ArmasOrgInfo[itemid][Arma_Custo]));
		strcat(MEGAString, string);

	    strcat(MEGAString, "{FFFFFF}Para concluir, digite {00FF00}a quantidade de munição{DBDCE0} (ao equipar)\n\n");

		strcat(MEGAString, "{FF6347}Observação: {7D8084}Os materiais são gastos de acordo com a quantidade de munição que a arma possui.\n");
	}
	
	ShowPlayerDialog(playerid, 8923, DIALOG_STYLE_INPUT, "{75A06B}Loja Org: {FFFFFF}Confirmar Compra", MEGAString, "Comprar", "Cancelar");
}

stock OnPlayerBuyLojaOrg(playerid, itemid, custo, municao)
{
	if (!CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][itemid] && CofreOrg[GetPlayerOrg(playerid)][orgDinheiro] < custo)
		return SendClientMessage(playerid, -1, "A organização não possui esse valor no cofre.");

	new string[165];

	switch (itemid)
	{
	    case Arma_None:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][0])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 0; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 0;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][0] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 0; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 0;
		}
	
        case Arma_BrassKnuckles:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][1])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 1; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
				
				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);
				
				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][1] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 1; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}

        case Arma_GolfClub:
		{
            if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][2])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 2; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][2] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 2; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}

		case Arma_Nightstick:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][3])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 3; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][3] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 3; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		
		case Arma_Knife:
		{
		    if (!CofreOrg[GetPlayerOrg(playerid)][orgVIP]) return SendClientMessage(playerid, -1, "A arma selecionada é apenas para organização VIP.");
		
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][4])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 4; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][4] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 4; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		
		case Arma_BaseballBat:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][5])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 5; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][5] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 5; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_Shovel:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][6])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 6; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][6] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 6; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_PoolCue:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][7])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 7; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][7] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 7; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_Katana:
		{
		    if (!CofreOrg[GetPlayerOrg(playerid)][orgVIP]) return SendClientMessage(playerid, -1, "A arma selecionada é apenas para organização VIP.");
		
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][8])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 8; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][8] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 8; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_PurpleDildo:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][9])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 10; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][9] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 10; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_Cane:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][10])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 15; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma branca.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][0]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][10] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][0] = 15; CofreOrg[GetPlayerOrg(playerid)][municaoArma][0] = 1;
		}
		case Arma_Extinguisher:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][11])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 42; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma especial.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][1]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][11] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 42; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;
		}
		case Arma_Spraycan:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][12])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 41; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma especial.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][1]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][12] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 41; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;
		}
		case Arma_Camera:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][13])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 43; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma especial.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][1]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][13] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][1] = 43; CofreOrg[GetPlayerOrg(playerid)][municaoArma][1] = municao;
		}
		
		case Arma_9mm:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][14])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 22; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como pistola.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][2]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][14] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 22; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;
		}
		
		case Arma_Silenced9mm:
		{
		    if (!CofreOrg[GetPlayerOrg(playerid)][orgVIP]) return SendClientMessage(playerid, -1, "A arma selecionada é apenas para organização VIP.");
		
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][15])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 23; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como pistola.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][2]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][15] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 23; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;
		}
		
		case Arma_DesertEagle:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][16])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 24; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como pistola.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][2]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][16] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][2] = 24; CofreOrg[GetPlayerOrg(playerid)][municaoArma][2] = municao;
		}
		
		case Arma_Shotgun:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][17])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 25; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como shotgun.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][3]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][17] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 25; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;
		}
		
		case Arma_SawnoffShotgun:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][18])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 26; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como shotgun.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][3]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][18] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 26; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;
		}
		
		case Arma_CombatShotgun:
		{
		    if (!CofreOrg[GetPlayerOrg(playerid)][orgVIP]) return SendClientMessage(playerid, -1, "A arma selecionada é apenas para organização VIP.");
		
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][19])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 27; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como shotgun.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][3]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][19] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][3] = 27; CofreOrg[GetPlayerOrg(playerid)][municaoArma][3] = municao;
		}
		
		case Arma_Ak47:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][20])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][4] = 30; CofreOrg[GetPlayerOrg(playerid)][municaoArma][4] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como metralhadora.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][4]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][20] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][4] = 30; CofreOrg[GetPlayerOrg(playerid)][municaoArma][4] = municao;
		}
		
		case Arma_M4:
		{
		    if (!CofreOrg[GetPlayerOrg(playerid)][orgVIP]) return SendClientMessage(playerid, -1, "A arma selecionada é apenas para organização VIP.");

		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][21])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][4] = 31; CofreOrg[GetPlayerOrg(playerid)][municaoArma][4] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como metralhadora.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][4]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][21] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][4] = 31; CofreOrg[GetPlayerOrg(playerid)][municaoArma][4] = municao;
		}
		
		case Arma_MicroSMG:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][22])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 28; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como sub-metralhadora.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][5]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][22] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 28; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;
		}
		
		case Arma_MP5:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][23])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 29; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como sub-metralhadora.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][5]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][23] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 29; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;
		}
		
		case Arma_Tec9:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][24])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 32; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como sub-metralhadora.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][5]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][24] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][5] = 32; CofreOrg[GetPlayerOrg(playerid)][municaoArma][5] = municao;
		}
		
		case Arma_CountryRifle:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][25])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][6] = 33; CofreOrg[GetPlayerOrg(playerid)][municaoArma][6] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como rifle.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][6]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][25] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][6] = 33; CofreOrg[GetPlayerOrg(playerid)][municaoArma][6] = municao;
		}
		
		case Arma_SniperRifle:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][26])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][6] = 34; CofreOrg[GetPlayerOrg(playerid)][municaoArma][6] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como rifle.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][6]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][26] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][6] = 34; CofreOrg[GetPlayerOrg(playerid)][municaoArma][6] = municao;
		}
		
		case Arma_Grenade:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][27])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][7] = 16; CofreOrg[GetPlayerOrg(playerid)][municaoArma][7] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como granada.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][7]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][27] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][7] = 16; CofreOrg[GetPlayerOrg(playerid)][municaoArma][7] = municao;
		}
		
		case Arma_TearGas:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][28])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][7] = 17; CofreOrg[GetPlayerOrg(playerid)][municaoArma][7] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como granada.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][7]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][28] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][7] = 17; CofreOrg[GetPlayerOrg(playerid)][municaoArma][7] = municao;
		}
		
		case Arma_RPG:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][29])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][8] = 35; CofreOrg[GetPlayerOrg(playerid)][municaoArma][8] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma especial.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][8]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][29] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][8] = 35; CofreOrg[GetPlayerOrg(playerid)][municaoArma][8] = municao;
		}
		
		case Arma_HSRocket:
		{
		    if (CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][30])
		    {
				CofreOrg[GetPlayerOrg(playerid)][modeloArma][8] = 36; CofreOrg[GetPlayerOrg(playerid)][municaoArma][8] = municao;

				format(string,sizeof(string), "» %s: {E4D88D}%s, %s setou a arma %s como arma especial.", GetNomeOrg(GetPlayerOrg(playerid)), GetPlayerCargo(playerid), PlayerName[playerid], NomeArma(CofreOrg[GetPlayerOrg(playerid)][modeloArma][8]));
				SendFamilyMessage(GetPlayerOrg(playerid), GetPlayerColor(playerid), string);

				return true;
			}
			else CofreOrg[GetPlayerOrg(playerid)][ArmaLoja][30] = true; CofreOrg[GetPlayerOrg(playerid)][modeloArma][8] = 36; CofreOrg[GetPlayerOrg(playerid)][municaoArma][8] = municao;
		}
 	}

 	saveOrg(GetPlayerOrg(playerid));

	format(string, sizeof string, "(Loja Org) » {FFFFFF}%s comprou a arma {7D8084}%s{FFFFFF} para a {%s}%s", PlayerName[playerid], ArmasOrgInfo[itemid][Arma_Nome], GetOrgColor(GetPlayerOrg(playerid)), NomeORG(playerid));
	SendClientMessageToAll(0x75A06BFF, string);

    CofreOrg[GetPlayerOrg(playerid)][orgDinheiro] -= custo;

	MEGAString[0] = EOS;

	format(string, sizeof string, "{75A06B}× Loja da Organização: {DBDCE0}Você comprou a arma: {7D8084}%s\n\n", ArmasOrgInfo[itemid][Arma_Nome]);
	strcat(MEGAString, string);

	format(string, sizeof string, "{DBDCE0}Custo da arma: {7D8084}$%s {75A06B}(do cofre da org)\n", FormatGrana(custo));
	strcat(MEGAString, string);

	format(string, sizeof string, "{DBDCE0}Dinheiro restante do cofre: {7D8084}$%s\n\n", FormatGrana(CofreOrg[GetPlayerOrg(playerid)][orgDinheiro]));
	strcat(MEGAString, string);

	strcat(MEGAString, "{FF6347}Observação: {7D8084}A arma que você acaba de comprar não é reembolsavel.\n");

	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{75A06B}Loja Organização: {FFFFFF}Compra Concluida", MEGAString, "Fechar", "");

	format(string, sizeof string, "Loja organização: %s comprou a arma %s {9ACD32}por $%s para a %s.", PlayerName[playerid], ArmasOrgInfo[itemid][Arma_Nome], FormatGrana(custo), NomeORG(playerid));
 	AdminChatToAll(COLOR_LIGHTGREEN, string, 1); server_log("lojaorg", string);
	return true;
}

// ----------------------------------------------------------------------------------------------------------------

serverCallback:showDialogDefinicoes(playerid, orgid)
{
    new string[128];
	MEGAString[0] = EOS;

	Controle(playerid, 1);

 	strcat(MEGAString, "(Item e/ou arma)\t(Quant. ou munição)\n");

	format(string, sizeof string, "{EBE8E8}Limite de {9C9C9C}Maconha\t{DF8F43}%sg\n", FormatMoney(CofreOrg[orgid][Maconha]));
	strcat(MEGAString, string);

	for(new loopx; loopx < 9; loopx++)
	{
		if (CofreOrg[orgid][municaoArma][loopx] > 0)
		{
			format(string, sizeof string, "{EBE8E8}Editar slot (%d): {9C9C9C}%s\t{5ED661}%s de munição\n", loopx, NomeArma(CofreOrg[orgid][modeloArma][loopx]), FormatGrana(CofreOrg[orgid][municaoArma][loopx]));
			strcat(MEGAString, string);
		}
		else
		{
			format(string, sizeof string, "{EBE8E8}Editar slot (%d): {9C9C9C}Nenhuma\t{5ED661}0 de munição\n", loopx);
			strcat(MEGAString, string);
		}
	}

	format(string, sizeof string, "{EBE8E8}Pedido de {9C9C9C}Materiais\t{5ED661}%sg\n", FormatMoney(CofreOrg[orgid][cMateriais]));
	strcat(MEGAString, string);

	format(string, sizeof string, "{EBE8E8}Pedido de {9C9C9C}Maconha\t{5ED661}%sg\n", FormatMoney(CofreOrg[orgid][cMaconha]));
	strcat(MEGAString, string);
	
	strcat(MEGAString, "Cofre da organização {9C9C9C}(Drogas/Dinheiro)\t{5ED661}(deposite)\n");

	strcat(MEGAString, "Editar salário dos {9C9C9C}membros\t{5ED661}(por cargo)\n");

	ShowPlayerDialog(playerid, 8547, DIALOG_STYLE_TABLIST_HEADERS, "{DACB70}Definições da organização", MEGAString, "Prosseguir", "Retornar");

	return true;
}

serverCallback: weaponsOrganizacao(playerid, orgid)
{
    if (!GetPlayerOrg(playerid)) return SendClientMessage(playerid,-1, "Você não é membro de uma organização.");

   	if (gettime() < GetPVarInt(playerid, #varFlood_equiparplayer)) return SendClientMessage(playerid, -1, "Você não pode usar essa função com tanta frequencia.");

	if (PlayerInfo[playerid][pCargo] < 1) return SendClientMessage(playerid,-1, "Você precisa ser cargo 1 ou maior para pegar equipamentos.");
	
	new string[128];

	if (!CofreOrg[orgid][orgVIP] && OrgIsBuyMateriais(orgid))
	{
		new totalMunicoes = (CofreOrg[orgid][municaoArma][0] + CofreOrg[orgid][municaoArma][1] + CofreOrg[orgid][municaoArma][2] + CofreOrg[orgid][municaoArma][3] + CofreOrg[orgid][municaoArma][4] + CofreOrg[orgid][municaoArma][5]);
		new somaMateriais = (CofreOrg[orgid][Materiais] - totalMunicoes/40);

		if (CofreOrg[orgid][Materiais] < totalMunicoes/20)
		{
			format(string, sizeof string, "A sua organização está sem materias (Restam: %d materiais no cofre)", CofreOrg[orgid][Materiais]);
			return SendClientMessage(playerid, -1, string);
 		}

		ResetPlayerWeapons(playerid);           // Resetar as Armas
		SetPlayerHealth(playerid, 100);         // Vida 100 por cento
		SetPlayerArmour(playerid, 100);         // Colete 100 por cento
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][0], CofreOrg[orgid][municaoArma][0]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][1], CofreOrg[orgid][municaoArma][1]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][2], CofreOrg[orgid][municaoArma][2]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][3], CofreOrg[orgid][municaoArma][3]);
	  	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][4], CofreOrg[orgid][municaoArma][4]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][5], CofreOrg[orgid][municaoArma][5]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][6], CofreOrg[orgid][municaoArma][6]);

	   	sacar_CofreOrgMat(orgid, somaMateriais);

	   	format(string, sizeof(string), "» %s: {E4D88D}Você se equipou e gastou (%sg de materiais da HQ)", NomeORG(playerid), FormatMoney(totalMunicoes/20));
		SendClientMessage(playerid, GetPlayerColor(playerid), string);

		SetPVarInt(playerid, #varFlood_equiparplayer, gettime() + 15);
   	}
   	else if (CofreOrg[orgid][orgVIP] && OrgIsBuyMateriais(orgid))
   	{
   		new totalMunicoes = (CofreOrg[orgid][municaoArma][0] + CofreOrg[orgid][municaoArma][1] + CofreOrg[orgid][municaoArma][2] + CofreOrg[orgid][municaoArma][3] + CofreOrg[orgid][municaoArma][4] + CofreOrg[orgid][municaoArma][5] + CofreOrg[orgid][municaoArma][6] + CofreOrg[orgid][municaoArma][7]);
		new somaMateriais = (CofreOrg[orgid][Materiais] - totalMunicoes/70);

		if (CofreOrg[orgid][Materiais] < totalMunicoes/25)
		{
			format(string, sizeof string, "A sua organização está sem materias (Restam: %d materiais no cofre)", CofreOrg[orgid][Materiais]);
			return SendClientMessage(playerid, -1, string);
 		}

		ResetPlayerWeapons(playerid);           // Resetar as Armas
		SetPlayerHealth(playerid, 100);         // Vida 100 por cento
		SetPlayerArmour(playerid, 100);         // Colete 100 por cento
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][0], CofreOrg[orgid][municaoArma][0]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][1], CofreOrg[orgid][municaoArma][1]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][2], CofreOrg[orgid][municaoArma][2]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][3], CofreOrg[orgid][municaoArma][3]);
	  	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][4], CofreOrg[orgid][municaoArma][4]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][5], CofreOrg[orgid][municaoArma][5]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][6], CofreOrg[orgid][municaoArma][6]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][7], CofreOrg[orgid][municaoArma][7]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][8], CofreOrg[orgid][municaoArma][8]);

	   	sacar_CofreOrgMat(orgid, somaMateriais);

	   	format(string, sizeof(string), "» %s: {E4D88D}Você se equipou e gastou (%sg de materiais da HQ)", NomeORG(playerid), FormatMoney(totalMunicoes/25));
		SendClientMessage(playerid, GetPlayerColor(playerid), string);

		SetPVarInt(playerid, #varFlood_equiparplayer, gettime() + 15);
   	}
   	else if (CofreOrg[orgid][orgVIP] && !OrgIsBuyMateriais(orgid))
   	{
		ResetPlayerWeapons(playerid);           // Resetar as Armas
		SetPlayerHealth(playerid, 100);         // Vida 100 por cento
		SetPlayerArmour(playerid, 100);         // Colete 100 por cento
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][0], CofreOrg[orgid][municaoArma][0]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][1], CofreOrg[orgid][municaoArma][1]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][2], CofreOrg[orgid][municaoArma][2]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][3], CofreOrg[orgid][municaoArma][3]);
	  	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][4], CofreOrg[orgid][municaoArma][4]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][5], CofreOrg[orgid][municaoArma][5]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][6], CofreOrg[orgid][municaoArma][6]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][7], CofreOrg[orgid][municaoArma][7]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][8], CofreOrg[orgid][municaoArma][8]);

	   	format(string, sizeof(string), "» %s: {E4D88D}Você se equipou e sua HQ não gasta materiais.", NomeORG(playerid));
		SendClientMessage(playerid, GetPlayerColor(playerid), string);

		SetPVarInt(playerid, #varFlood_equiparplayer, gettime() + 15);
   	}
   	else
   	{
		ResetPlayerWeapons(playerid);           // Resetar as Armas
		SetPlayerHealth(playerid, 100);         // Vida 100 por cento
		SetPlayerArmour(playerid, 100);         // Colete 100 por cento
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][0], CofreOrg[orgid][municaoArma][0]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][1], CofreOrg[orgid][municaoArma][1]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][2], CofreOrg[orgid][municaoArma][2]);
		GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][3], CofreOrg[orgid][municaoArma][3]);
	  	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][4], CofreOrg[orgid][municaoArma][4]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][5], CofreOrg[orgid][municaoArma][5]);
	   	GivePlayerWeapon(playerid, CofreOrg[orgid][modeloArma][6], CofreOrg[orgid][municaoArma][6]);

	   	format(string, sizeof(string), "» %s: {E4D88D}Você se equipou e sua HQ não gasta materiais.", NomeORG(playerid));
		SendClientMessage(playerid, GetPlayerColor(playerid), string);

		SetPVarInt(playerid, #varFlood_equiparplayer, gettime() + 15);
   	}
   	return true;
}
