/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: mSelection
						 ==========================

\**--------------------------------------------------------------------------**/

new SkinsList = mS_INVALID_LISTID;
new BonesList = mS_INVALID_LISTID;
new OculosList = mS_INVALID_LISTID;
new BandanasList = mS_INVALID_LISTID;
new RelogiosList = mS_INVALID_LISTID;
new GuitarrasList = mS_INVALID_LISTID;
new SkinsCopsList = mS_INVALID_LISTID;
new CarrosFamilyList = mS_INVALID_LISTID;
new CapaceteList = mS_INVALID_LISTID;

hook OnGameModeInit()
{
    SkinsList = LoadModelSelectionMenu(Pasta_Skins);
    SkinsCopsList = LoadModelSelectionMenu("ArquivosBPS/lSelections/skinscops.txt");
    //Acessorios
    BonesList = LoadModelSelectionMenu("ArquivosBPS/lSelections/bones.txt");
    OculosList = LoadModelSelectionMenu("ArquivosBPS/lSelections/oculos.txt");
    BandanasList = LoadModelSelectionMenu("ArquivosBPS/lSelections/bandanas.txt");
    RelogiosList = LoadModelSelectionMenu("ArquivosBPS/lSelections/relogios.txt");
    GuitarrasList = LoadModelSelectionMenu("ArquivosBPS/lSelections/guitarras.txt");
    // Carros das familias
    CarrosFamilyList = LoadModelSelectionMenu("ArquivosBPS/lSelections/carrosfamilia.txt");
    // Capacetes
    CapaceteList = LoadModelSelectionMenu("ArquivosBPS/lSelections/capacetes.txt");

    return 1;
}






