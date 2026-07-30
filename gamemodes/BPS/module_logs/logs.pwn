/**--------------------------------------------------------------------------**\
 ______ ______  ______     __  ______  ______  ______     ______  __  ______ __  __
/\  == /\  == \/\  __ \   /\ \/\  ___\/\  ___\/\__  _\   /\  ___\/\ \/\__  _/\ \_\ \
\ \  _-\ \  __<\ \ \/\ \ _\_\ \ \  __\\ \ \___\/_/\ \/   \ \ \___\ \ \/_/\ \\ \____ \
 \ \_\  \ \_\ \_\ \_____/\_____\ \_____\ \_____\ \ \_\    \ \_____\ \_\ \ \_\\/\_____\
  \/_/   \/_/ /_/\/_____\/_____/\/_____/\/_____/  \/_/     \/_____/\/_/  \/_/ \/_____/

						 ==========================
		                    Brasil Play Start
                              ® 2013 - 2017
                             Módulo: Login - desativado
						 ==========================

\**--------------------------------------------------------------------------**/


stock logStringServer[256];

#define Log::(%0,%1) \
		serverLogEx(%0, (format(logStringServer, 256, %1), logStringServer))
		
#define Protocolo::(%0,%1) \
		atendimentoProtocolo(%0, (format(logStringServer, 256, %1), logStringServer))

stock serverLogEx(namelog[], logtext[])
{
	new File:fileLog;
	new fileString[256];

	format(fileString, sizeof (fileString), "ArquivosBPS/Logs/log_%s.txt", namelog);

	fileLog = fopen(fileString, io_append);

	if (fileLog)
	{
	    static date[3];
	    static shour[3];

	    getdate(date[2], date[1], date[0]);
	    gettime(shour[0], shour[1], shour[2]);

	    format(fileString, sizeof (fileString), "%02d-%02d-%04d %02d:%02d:%02d|%s\t\t|%s\r\n", date[0], date[1], date[2], shour[0], shour[1], shour[2], namelog, logtext);
	    fwrite(fileLog, fileString);
	    fclose(fileLog);
	}
}

stock atendimentoProtocolo(namelog[], logtext[])
{
	new File:fileProt;
	new fileString[256];

	format(fileString, sizeof (fileString), "ArquivosBPS/Logs/Protocolos/%s.txt", namelog);

	fileProt = fopen(fileString, io_append);

	if (fileProt)
	{
	    static date[3];
	    static shour[3];

	    getdate(date[2], date[1], date[0]);
	    gettime(shour[0], shour[1], shour[2]);

	    format(fileString, sizeof (fileString), "%02d-%02d-%04d %02d:%02d:%02d|%s\t\t|%s\r\n", date[0], date[1], date[2], shour[0], shour[1], shour[2], namelog, logtext);
	    fwrite(fileProt, fileString);
	    fclose(fileProt);
	}
}

serverCallback:server_log(nome_log[], log_texto[])
{
	new query[345];
	
	mysql_format(mySQL_Server, query, sizeof(query), "INSERT INTO `logs` VALUES (DEFAULT, '%e', CURRENT_TIMESTAMP(), '%e')", nome_log, log_texto);
	mysql_tquery(mySQL_Server, query);
}
