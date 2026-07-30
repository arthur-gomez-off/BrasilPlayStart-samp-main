/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Area neutra
						 ==========================

\**--------------------------------------------------------------------------**/

new Float: AreasNeutras[2][4] =
{
	{1067.4689,-1390.3721,  1247.4521,-1285.9155}, // Hospital
	{948.90484619, -1933.35961914, 1033.90478515, -1828.35961914} // Spawn Civil
};

new GZNeutras[sizeof (AreasNeutras)];

stock IsPlayerInAreaNeutra(playerid)
{
	// Interior prefeitura
	if (IsPlayerInRangeOfPoint(playerid, 100.0, -501.0428,317.5115,2004.5909)) return true;

	// Outros
	for(new areas; areas < sizeof (AreasNeutras); areas++)
	{
	    if (IsPlayerInAreaEx(playerid, AreasNeutras[areas][0], AreasNeutras[areas][1], AreasNeutras[areas][2], AreasNeutras[areas][3])) return true;
	}
	return false;
}

stock CreateServerAreasNeutras()
{
	for(new areas; areas < sizeof (AreasNeutras); areas++)
	{
	    GZNeutras[areas] = GangZoneCreate(AreasNeutras[areas][0], AreasNeutras[areas][1], AreasNeutras[areas][2], AreasNeutras[areas][3]);
	}
}

stock ShowPlayerAreasNeutras(playerid)
{
	for(new areas; areas < sizeof (AreasNeutras); areas++)
	{
	    GangZoneShowForPlayer(playerid, GZNeutras[areas], 0x00FFFFAA);
	}
}
