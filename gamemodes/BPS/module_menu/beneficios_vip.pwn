

		/*____________________________________________________________________________________________________________________________________________

						 ___________   _________     ________
						|    ___   \  |    __   \  /         \          Brasil Play Start ®
						|   |___/  |  |   |__|  | |    ______/              Fundação: Theus_Crazzy
						|   ______/   |    _____/ |   |______                   Data: 22/02/2016
						|         \   |   /       \          \                      Modulo: Menu de configurações
						|    ____  |  |   |        \_____    /                          
						|   |___/  |  |   |        /         \                              Theus_Crazzy (Desenvolvedor do módulo)
						|_________/   |___|        \_________/                                  Descrição: Sistema de menu de configurações gerais


		____________________________________________________________________________________________________________________________________________*/


// ----------- Armas de kit --------------

stock weaponsDonateRank(playerid, rankvip)
{
	switch (rankvip)
	{
		case 1:
		{
			ResetPlayerWeapons(playerid);           // Resetar as Armas
			SetPlayerHealth(playerid, 100);         // Vida 100 por cento
			SetPlayerArmour(playerid, 100);         // Colete 100 por cento
			GivePlayerWeapon(playerid, 1, 1);       // Soco inglês
			GivePlayerWeapon(playerid, 4, 1);       // Faca
			GivePlayerWeapon(playerid, 16, 10);     // Granada
			GivePlayerWeapon(playerid, 24, 999);    // Eagle
		   	GivePlayerWeapon(playerid, 27, 999);    // Combat-Shotgun
		   	GivePlayerWeapon(playerid, 29, 999);
		   	GivePlayerWeapon(playerid, 31, 999);
			GivePlayerWeapon(playerid, 34, 999);
		   	GivePlayerWeapon(playerid, 35, 5);
		   	GivePlayerWeapon(playerid, 41, 9999);
		}
		case 2:
		{
			ResetPlayerWeapons(playerid);
	   		SetPlayerHealth(playerid, 100);
			SetPlayerArmour(playerid, 100);
			GivePlayerWeapon(playerid, 1, 1);
			GivePlayerWeapon(playerid, 8, 1);
			GivePlayerWeapon(playerid, 17, 10);
			GivePlayerWeapon(playerid, 24, 999);
   			GivePlayerWeapon(playerid, 25, 999);
    		GivePlayerWeapon(playerid, 29, 999);
    		GivePlayerWeapon(playerid, 30, 999);
    		GivePlayerWeapon(playerid, 34, 999);
    		GivePlayerWeapon(playerid, 35, 5);
    		GivePlayerWeapon(playerid, 42, 9999);
		}
		case 3:
		{
		    ResetPlayerWeapons(playerid);
	   		SetPlayerHealth(playerid, 100);
			SetPlayerArmour(playerid, 100);
			GivePlayerWeapon(playerid, 1, 1);
			GivePlayerWeapon(playerid, 4, 1);
			GivePlayerWeapon(playerid, 17, 10);
			GivePlayerWeapon(playerid, 24, 999);
   			GivePlayerWeapon(playerid, 25, 999);
    		GivePlayerWeapon(playerid, 29, 999);
    		GivePlayerWeapon(playerid, 31, 999);
    		GivePlayerWeapon(playerid, 34, 999);
    		GivePlayerWeapon(playerid, 35, 5);
    		GivePlayerWeapon(playerid, 42, 9999);
 		}
 		case 4:
 		{
 		    ResetPlayerWeapons(playerid);
	   		SetPlayerHealth(playerid, 100);
			SetPlayerArmour(playerid, 100);
			GivePlayerWeapon(playerid, 4, 1);
			GivePlayerWeapon(playerid, 24, 999);
			GivePlayerWeapon(playerid, 25, 999);
			GivePlayerWeapon(playerid, 29, 999);
			GivePlayerWeapon(playerid, 31, 999);
 			GivePlayerWeapon(playerid, 34, 999);
		}
		case 5:
		{
		    ResetPlayerWeapons(playerid);
	   		SetPlayerHealth(playerid, 100);
			SetPlayerArmour(playerid, 100);
			GivePlayerWeapon(playerid, 1, 1);
			GivePlayerWeapon(playerid, 4, 1);
			GivePlayerWeapon(playerid, 16, 10);
			GivePlayerWeapon(playerid, 24, 999);
   			GivePlayerWeapon(playerid, 27, 999);
    		GivePlayerWeapon(playerid, 29, 999);
    		GivePlayerWeapon(playerid, 31, 999);
    		GivePlayerWeapon(playerid, 34, 999);
    		GivePlayerWeapon(playerid, 36, 5);
    		GivePlayerWeapon(playerid, 41, 9999);
		}
	}
}
