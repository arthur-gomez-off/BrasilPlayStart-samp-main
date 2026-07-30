/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                       Módulo: Pedido de musicas - radio
						 ==========================

\**--------------------------------------------------------------------------**/

#define MAX_PEDIDOS_MUSICAS    (30)

enum enumPedido
{
	bool:
		pedidoValid,
		pedidoTime,
		pedidoNick[MAX_PLAYER_NAME],
		pedidoMusic[128],
}
static PedidoMusica[MAX_PEDIDOS_MUSICAS][enumPedido];

// Stocks

stock pedirMusica(playerid, NomeMusica[])
{
	for(new musicas = MAX_PEDIDOS_MUSICAS - 1; musicas > 0; musicas--)
	{
	    PedidoMusica[musicas][pedidoValid] 	= PedidoMusica[musicas - 1][pedidoValid];
	    PedidoMusica[musicas][pedidoTime] 	= PedidoMusica[musicas - 1][pedidoTime];
	    format(PedidoMusica[musicas][pedidoNick], MAX_PLAYER_NAME, PedidoMusica[musicas - 1][pedidoNick]);
	    format(PedidoMusica[musicas][pedidoMusic], 128, PedidoMusica[musicas - 1][pedidoMusic]);
	}
    PedidoMusica[0][pedidoValid] 	= true;
    PedidoMusica[0][pedidoTime] 	= gettime();
    format(PedidoMusica[0][pedidoNick], MAX_PLAYER_NAME, PlayerName[playerid]);
    format(PedidoMusica[0][pedidoMusic], 128, NomeMusica);
}

stock listPedidos(playerid)
{
	MEGAString[0] = EOS;
	
	new string[144];
	
	strcat(MEGAString, "Nick\tTempo do pedido\tMúsica\n");
	
	for(new musicas; musicas < MAX_PEDIDOS_MUSICAS; musicas++)
	{
	    if (!PedidoMusica[musicas][pedidoValid])
	        continue;
	
	    new tempopedido = gettime() - PedidoMusica[musicas][pedidoTime];
	
	    if (tempopedido > (30 * 60))
	        continue;
	
	    format(string, sizeof string, "%s\t%s\t%s\n", PedidoMusica[musicas][pedidoNick], ConvertTime(tempopedido), PedidoMusica[musicas][pedidoMusic]);
        strcat(MEGAString, string);
	}
	ShowPlayerDialog(playerid, 0, DIALOG_STYLE_TABLIST_HEADERS, "Últimos pedidos", MEGAString, "Fechar", "");
	
	return true;
}

CMD:pedidos(playerid) return listPedidos(playerid);
CMD:pedirmusica(playerid) return showDialogPedido(playerid);
alias:pedirmusica("fazerpedido");

CMD:avr(playerid, result[])
{
	if (PlayerInfo[playerid][pLocutor] < 1) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

	if (isnull(result)) return SendClientMessage(playerid, -1, "Modo de uso: /avr (texto)");

	new string[144];

	format(string, sizeof(string), "o< (( {FA8072}%s, %s: {FFA07A}%s ))", GetLocutorCargo(playerid), PlayerName[playerid], result);
	SendClientMessageToAll(0xFFA07AFF, string);

	return true;
}

CMD:locutando(playerid, params[])
{
	if (PlayerInfo[playerid][pLocutor] < 1) return SendClientMessage(playerid, -1, "Você não tem autorização para usar esse comando.");

	new string[80];

	foreach(new i : Player)
	{
	    format(string, sizeof(string), "Radio ~n~~y~%s~n~~g~~h~Disponivel", PlayerName[playerid]);
		GameTextForPlayer(i, string, 5000, 1);
	}
	return true;
}

CMD:radio(playerid)
{
    MEGAString [0] = EOS;

	strcat(MEGAString, "{00FFFF}  • {00FF00}Ligar rádio\n");
	strcat(MEGAString, "{00FFFF}  • {00FFFF}Pedir música\n");
	strcat(MEGAString, "{00FFFF}  • {0000FF}Locutores online\n");
	strcat(MEGAString, "{00FFFF}  • {FFFF00}Lista de locutores\n");
	strcat(MEGAString, "{00FFFF}  • {FFAA00}Últimos pedidos\n");
	strcat(MEGAString, "{00FFFF}  • {AAAAAA}Outras músicas\n");
	strcat(MEGAString, "{00FFFF}  • {576176}Desligar rádio\n");

   	ShowPlayerDialog(playerid, 4321, DIALOG_STYLE_LIST, "{00FFFF} • {FFFFFF}Menu Rádio BPS", MEGAString, "Selecionar", "Fechar");
	return true;
}

stock showDialogPedido(playerid)
{
	ShowPlayerDialog(playerid, 7536, DIALOG_STYLE_INPUT,
	"Pedindo uma música...",
	"* Digite abaixo o nome do artista e música que deseja ouvir:\n\n\
	Exemplo: {888888}Eminem - Not afraid\n\n\
	{FF4444}OBS: {AAAAAA}Nã coloque outra coisa a não ser o nome do artista e música!", "Pedir", "Cancelar");

	return true;
}



