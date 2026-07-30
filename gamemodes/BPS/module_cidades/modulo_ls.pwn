
new Text3D:OwnerMercadoNegroText, Text3D:OwnerFabricaMateriaisText;

new actorBanco[6],
	actorFarmacia[4];

stock load_Server3DTextLabel()
{
	// Servidor: Geral
	CreateDynamic3DTextLabel("Tia do cash", 0xFFFF00F7, 1479.61353, -1658.53577, 14.35573 + 1.5, 20.0);     																	// Tia do Cash

	// Locais de roubos: Laser do cofre
    CreateDynamic3DTextLabel("Aperte 'F' para desativar os lasers",0xFFFFFFAA, 2146.64551, 1612.74670, 835.40332, 4.0); 														// Laser's Cofre Roubo
    CreateDynamic3DTextLabel("Aperte 'F' para abrir o cofre",0xFFFFFFAA, 2146.67065, 1633.03381, 835.57257, 4.0);																// Laser's Cofre Roubo
    CreateDynamic3DTextLabel("Use /explodircofre para tentar explodir a porta",0xFFFFFFAA, 2148.09399, 1633.38513, 835.75317, 5.0);												// Laser's Cofre Roubo

	// Organização: Polícia Rodoviária
	CreateDynamic3DTextLabel("Use {00FFFF}/verificar placa {FFFFFF}neste local",0xFFFFFFF6,221.4195,114.2523,1010.2188,6.0);                                                    // Polícia Rodoviária (verificar placa)

// Arena de treinos
    CreateDynamic3DTextLabel("{FFFFFF}Arena de Treinos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2695.5930,-1704.6952,11.8438,50.0);
    CreateDynamic3DTextLabel("{FFFFFF}Arena de Treinos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para sair",0xFFFFFFF6,-978.3629,1053.1130,1344.9878,50.0);
// Posto de gasolina
    CreateDynamic3DTextLabel("{FFFFFF}Galão de combustível\n{FFFFFF}Digite {E9ED19}/comprar galao {FFFFFF}para comprar um galão",0xFFFFFFF6, 1941.6409,-1764.9487,13.6406,10.0);
// Skins loja de roupas
    CreateDynamic3DTextLabel("{FFFFFF}Loja de Roupas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para escolher outra skin",0xFFFFFFF6, 161.5581,-83.5712,1001.8047,5.0);
    CreateDynamicPickup(1275, 23, 210.4596,-100.4582,1005.2578);//Skin binco
	CreateDynamic3DTextLabel("{FFFFFF}Loja de Roupas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para escolher outra skin",0xFFFFFFF6, 210.4596,-100.4582,1005.2578,5.0);
    CreateDynamicPickup(1275, 23, 161.5581,-83.5712,1001.8047);//Skin ZIP
	CreateDynamic3DTextLabel("{FFFFFF}Loja de Roupas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para escolher outra skin",0xFFFFFFF6, 202.4701,-136.1887,1002.8744,5.0);
    CreateDynamicPickup(1275, 23, 202.4701,-136.1887,1002.8744);//Skin ProLaps
    CreateDynamic3DTextLabel("{FFFFFF}Loja de Roupas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para escolher outra skin",0xFFFFFFF6, 206.3915,-9.2168,1001.2109,5.0);
    CreateDynamicPickup(1275, 23, 206.3915,-9.2168,1001.2109);//Skin Victim
    CreateDynamic3DTextLabel("{FFFFFF}Loja de Roupas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para escolher outra skin",0xFFFFFFF6, 204.3578,-159.3506,1000.5234,5.0);
    CreateDynamicPickup(1275, 23, 204.3578,-159.3506,1000.5234);//Skin DSs
// Abrir portao do apartamento
    CreateDynamic3DTextLabel("Use /portaopredio para abrir",0xFFFFFF70, 262.5076,-1639.5582,19.4608, 10.0);
// Seguradora
	CreateDynamic3DTextLabel("{FFFFFF}Seguradora\nPreço: {00AA00}$500.000\n{FFFFFF}Use o comando {00FFFF}/veiculo seguro {FFFFFF}para comprar um seguro para seu carro!",0xFFFFFFF6, 1167.3950,1348.2433,673.3744,5.0);
    CreateDynamicPickup(1239,23,1167.3950,1348.2433,673.3744,-1) ; // Seguradora
// Revendedora
	CreateDynamic3DTextLabel("{FFFFFF}Revendedora\n{FFFFFF}Use o comando {00FFFF}/veiculo revender {FFFFFF}para revender um de seus carros!",0xFFFFFFF6, 1167.8572,1342.1548,673.3744,5.0);
    CreateDynamicPickup(1239,23,1167.8572,1342.1548,673.3744,-1) ; // Revendedora
// Comprar contrato hospitalar
 	CreateDynamic3DTextLabel("{FFFFFF}Contrato Hospitalar\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar um contrato",0xFFFFFFF6, 1165.2799,-1322.6780,-44.2836,3.0);
    CreateDynamicPickup(2894, 23, 1165.2799,-1322.6780,-44.2836,-1) ; // contrato hospitalar
// Mercado Negro
    CreateDynamic3DTextLabel("{FFFFFF}Mercado Negro\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar algo",0xFFFFFFF6, 941.9362,2176.6089,1011.0234,10.0);
    CreateDynamicPickup(1254, 23, 941.9362,2176.6089,1011.0234); // Comprar itens mercado negro
    OwnerMercadoNegroText = CreateDynamic3DTextLabel("{FFFFFF}Use o comando {00FFFF}/dominar{FFFFFF} para dominar este local\nOrganização dona: {00FFFF}Nenhuma",0xFFFFFF77, 942.3033,2163.3245,1012.2277,20.0);
    CreateDynamic3DTextLabel("{FFFFFF}Processar maconha\n{FFFFFF}Use a maconha {00FFFF}SEMI-PRONTA {FFFFFF}aqui para processá-la",0xFFFFFFF6, 944.5869,2176.7280,1011.0234,10.0);
    CreateDynamicPickup(2901, 23, 944.5869,2176.7280,1011.0234); // Processar maconha

    OwnerFabricaMateriaisText = CreateDynamic3DTextLabel("Fábrica de Materiais\n\n{FFFFFF}Use: {E3DA7B}/dominar{FFFFFF} para tomar o local\nNenhuma organização dominou", 0x89DFE5F9, -961.3480,1907.2937,9.8657,20.0);
// Empregos
	CreateDynamic3DTextLabel("{FFFFFF}Emprego de Advogado\n{FFFFFF}Digite o comando {00FFFF}/emprego advogado {FFFFFF}para pegar o emprego",0xFFFFFFF6, 1739.2667,-1583.4945,14.1584,6.0);
    CreateDynamicPickup(1210, 23, 1739.2667,-1583.4945,14.1584); // Maleta
	CreateDynamic3DTextLabel("{FFFFFF}Agência de Empregos\n{FFFFFF}Digite o comando {00FFFF}/emprego pegar {FFFFFF}para pegar um emprego",0xFFFFFFF6, 1490.5330,1305.7826,1093.2964,6.0);
    CreateDynamicPickup(1210, 23, 1490.5330,1305.7826,1093.2964); // Maleta dentro da agência
	CreateDynamic3DTextLabel("{FFFFFF}Emprego de Gari\n{FFFFFF}Digite o comando {00FFFF}/emprego gari {FFFFFF}para pegar o emprego",0xFFFFFFF6, 2198.5359,-2010.0414,13.5469,6.0);
    CreateDynamicPickup(1210, 23, 2198.5359,-2010.0414,13.5469); // Maleta
    CreateDynamic3DTextLabel("Fabricante de Materiais\n{FFFFFF}Use: {E3DA7B}/emprego fabricante {FFFFFF}para pegar o emprego", 0xDBA75BFF, 2846.3477, 976.9812, 10.7500, 6.0);
    CreateDynamicPickup(1210, 23, 2846.3477, 976.9812, 10.7500); // Maleta

    CreateDynamic3DTextLabel("Comprar Produtos\n{FFFFFF}Use: {E3DA7B}/materiais produtos {FFFFFF}para comprar materiais", 0xDBA75BFF, -960.2817, 1855.4542, 9.0000, 6.0);
    CreateDynamicPickup(3014, 23, -960.2817, 1855.4542, 9.0000);


    CreateDynamic3DTextLabel("{FFFFFF}Emprego de Caminhoneiro\n{FFFFFF}Digite o comando {00FFFF}/emprego caminhoneiro {FFFFFF}para pegar o emprego",0xFFFFFFF6, 2183.0544,-2253.2124,14.7731,6.0);
    CreateDynamicPickup(1210, 23, 2183.0544,-2253.2124,14.7731); // Maleta

    CreateDynamic3DTextLabel("Aluguel de caminhões\n{FFFFFF}Pressione {8FAF73}'F' {FFFFFF}para alugar um caminhão", 0xE7EEE1FF, 2187.6685, -2252.7666, 13.4424, 15.0);

    CreateDynamic3DTextLabel("Carregar o caminhão\n{FFFFFF}Use {8FAF73}/comprarprodutos {FFFFFF}para carregar o caminhão", 0xE7EEE1FF, 2227.3552, -2225.3704, 13.6299, 30.0);

// Lotérica
	CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/loterica {FFFFFF}para pagar suas despesas",0xFFFFFF77, 822.0084,6.3861,1004.1797,6.0);
    CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/loterica {FFFFFF}para pagar suas despesas",0xFFFFFF77, 822.0084,4.1540,1004.1797,6.0);
    CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/loterica {FFFFFF}para pagar suas despesas",0xFFFFFF77, 822.0085,1.8853,1004.1797,6.0);
    CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/loterica {FFFFFF}para pagar suas despesas",0xFFFFFF77, 822.0086,-0.3084,1004.1797,6.0);
    CreateDynamicPickup(1274,23,822.0084,6.3861,1004.1797,-1) ; // Lotérica
    CreateDynamicPickup(1274,23,822.0084,4.1540,1004.1797,-1) ; // Lotérica
    CreateDynamicPickup(1274,23,822.0085,1.8853,1004.1797,-1) ; // Lotérica
    CreateDynamicPickup(1274,23,822.0086,-0.3084,1004.1797,-1) ; // Lotérica
// Itens loja de acessorios
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar um boné",0xFFFFFF77, 173.4013,-160.9632,1009.6730, 6.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar um óculos",0xFFFFFF77, 167.0412,-168.8854,1009.6802, 6.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar um relógio",0xFFFFFF77, 173.0898,-165.9161,1009.6730, 6.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar uma bandana",0xFFFFFF77, 167.0598,-163.2104,1009.6730, 6.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para comprar um acessócio",0xFFFFFF77, 176.2020,-169.9709,1009.6730, 6.0);
// Interior enforcer
	CreateDynamic3DTextLabel("/portaoenforcer", 0xFFFFFFAA, -25.7368, 39.4267, 1000.2366, 3.0);
	CreateDynamic3DTextLabel("Use /equipar para equipar-se", 0xFFFFFFAA, -27.5506, 40.9372, 1000.2366, 3.0);
// Porta da La Sante
    CreateDynamic3DTextLabel("Use /explodirporta para explodir",0xFFFFFFF6,1797.4373,-1578.9186,14.0851, 20.0);
// Outros
    CreateDynamic3DTextLabel("{FFFFFF}P.R.F\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2248.0339,-134.3159,26.7618, 10.0);
	CreateDynamic3DTextLabel("{FFFFFF}Agência de Empregos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1481.0116,-1771.4191,18.7958, 30.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para sair",0xFFFFFFF6, 1494.4199,1304.1959,1093.2891, 6.0);// agencia de empregos - saida
	CreateDynamic3DTextLabel("{FFFFFF}Prisão La Sante\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1800.0864,-1578.3821,14.0739, 30.0);
    Create3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para sair do presídio",0xFFFFFFF6,344.7534,39.0710,1001.5156, 15.0, 99);
	CreateDynamic3DTextLabel("{FFFFFF}HQ Staff\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6, -2385.6704, 2215.8264, 4.9844,25);
    CreateDynamic3DTextLabel("{FFFFFF}HQ Aztecas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1684.8771,-2098.8760,13.8343,15);
	CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/batercartao {FFFFFF}ou {00FFFF}/equipar {FFFFFF}neste local",0xFFFFFFF6,-1346.8774,491.9250,11.2027,25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Use {00FFFF}/batercartao {FFFFFF}ou {00FFFF}/equipar {FFFFFF}neste local",0xFFFFFFF6,359.1856,211.4973,1008.3829,25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Bater Cartão\n{FFFFFF}Use o comando {00FFFF}/batercartao {FFFFFF}neste local",0xFFFFFFF6,1530.3060,-1702.4915,6.2252,8.0);
    CreateDynamic3DTextLabel("{FFFFFF}Bater Cartão\n{FFFFFF}Use o comando {00FFFF}/batercartao {FFFFFF}neste local",0xFFFFFFF6,302.7936,-1529.9443,24.9219,8.0);
    CreateDynamic3DTextLabel("{FFFFFF}Bater Cartão\n{FFFFFF}Use o comando {00FFFF}/batercartao {FFFFFF}neste local",0xFFFFFFF6,240.6516,112.8062,1003.2188,8.0);
    CreateDynamic3DTextLabel("{FFFFFF}Bater Cartão\n{FFFFFF}Use o comando {00FFFF}/batercartao {FFFFFF}neste local",0xFFFFFFF6,255.1123,77.4241,1003.6406,8.0);
    CreateDynamic3DTextLabel("{FFFFFF}Bater Cartão\n{FFFFFF}Use o comando {00FFFF}/batercartao {FFFFFF}neste local",0xFFFFFFF6,255.1123,77.4241,1003.6406,8.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}neste local para equipar",0xFFFFFFF6,246.3115,121.0975,1003.2301,15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}neste local para equipar",0xFFFFFFF6,262.0182,71.0734,1003.2422,15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}neste local para equipar",0xFFFFFFF6,211.2608,185.8552,1003.0313,15.0);
    CreateDynamic3DTextLabel("{FFFFFF}Ginásio de Lutas\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para mudar seu estilo de lutar",0xFFFFFFF6,768.2192,-3.9873,1000.7203,15.0);
    CreateDynamic3DTextLabel("{FFFFFF}Departamento de Polícia Militar\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1554.9537,-1675.6584,16.1953,40.0);
    CreateDynamic3DTextLabel("{FFFFFF}Governo de Los Santos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1124.8303,-2036.9501,69.8830,30.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ dos Los Vagos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2808.3562,-1176.4606,25.3687,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ da Máfia Yakuza\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,690.7985,-1275.9355,13.5602,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ da Máfia Bratva\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6, 289.8943, -1373.6874, 14.8122,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ do Seville Boulevard\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2232.2180,-1458.5508,24.0173,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}Departamento da Polícia Federal\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,865.3195, -1634.3951, 14.9297,25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para sair do hospital",0xFFFFFFF6,1175.8210,-1325.9398,-44.2836, 10.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ da Groove Street\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2495.3481,-1691.1355,14.7656,25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Mercado 24-7\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ver o menu",0xFFFFFFF6,-26.8819,-89.6936,1003.5469,25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Elevador\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para usar",0xFFFFFFF6,1524.4977,-1677.9469,6.2188,10.0);
	CreateDynamic3DTextLabel("{FFFFFF}Elevador\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para usar",0xFFFFFFF6,1565.1235,-1666.9944,28.3956,10.0);
	CreateDynamic3DTextLabel("{FFFFFF}Elevador\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para usar",0xFFFFFFF6,246.2975,87.4735,1003.6406,10.0);
	CreateDynamic3DTextLabel("{FFFFFF}Menu de Licenças\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ver o menu",0xFFFFFFF6,-2033.3137,-117.4329,1035.1719,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ da FARC\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,424.2209,2536.6211,16.1484,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}Bar da Sons Of Anarchy\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2485.6860,89.4010,26.7737,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}Bar da Warlocks\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,681.6184,-474.1958,16.5363,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}HQ da Triad\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2770.6521,-1628.1273,12.1775,20.0);
	CreateDynamic3DTextLabel("{FFFFFF}Use o comando {00FFFF}/limparficha {FFFFFF}para limpar a ficha de alguém",0xFFFFFFF6,253.9280,69.6094,1003.6406,3);
	CreateDynamic3DTextLabel("{FFFFFF}Use o comando {00FFFF}/limparficha {FFFFFF}para limpar a ficha de alguém",0xFFFFFFF6,234.8419,111.2194,1003.2257,3);

	CreateDynamic3DTextLabel("Presentes\n{DBED15}Aperte ENTER para pegar seu presente\n{00FF00}Uma nova era está sendo desenvolvida", 0xFFFFFFF6, 1480.2086, -1639.5801, 14.1484, 15.0);
	CreateDynamicPickup(19057, 24, 1480.2086, -1639.5801, 14.1484);

    CreateDynamic3DTextLabel("{FFFFFF}[Area para medicos]\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ajustar os paciêntes",0xFFFFFFF6,1154.2106,-1324.4526,-44.2836,10.0);

    CreateDynamic3DTextLabel("{FFFFFF}HQ dos Reporteres\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6, 649.3264,-1353.8356,13.5470,20.0);

    CreateDynamic3DTextLabel("{FFFFFF}HQ do Estado Islâmico\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,-329.7025,1536.6123,76.6117,20.0);

//TextLabel Cofres ORG
	CreateDynamic3DTextLabel("Informações da Máfia Yakuza\nAperte ENTER para acessar o menu",0xFF0000FF,671.9144,-1271.4734,13.6250,25.0);
	CreateDynamic3DTextLabel("Informações da Máfia Bratva\nAperte ENTER para acessar o menu",0xFF0000FF,294.0777,-1372.6936,14.0260,25.0);
	CreateDynamic3DTextLabel("Informações do Máfia Cosa Nostra\nAperte ENTER para acessar o menu",0xFF0000FF,479.5926,-1531.1252,19.8107,25.0);
	CreateDynamic3DTextLabel("Informações da Policia Militar\nAperte ENTER para acessar o menu",0xFF0000FF,1568.6442,-1689.9729,6.2188,25.0);
    CreateDynamic3DTextLabel("Informações da ROTA\nAperte ENTER para acessar o menu",0xFF0000FF,2940.9106,-1957.8389,11.0405,25.0);
    CreateDynamic3DTextLabel("Informações da G.A.T.E\nAperte ENTER para acessar o menu",0xFF0000FF,-55.8733, -300.6442, 5.4297,25.0);
    CreateDynamic3DTextLabel("Informações do Forças Armadas\nAperte ENTER para acessar o menu",0xFF0000FF,-1341.9978,496.3586,11.1953,25.0);
    CreateDynamic3DTextLabel("Informações dos Los Aztecas\nAperte ENTER para acessar o menu",0xFF0000FF,1690.1144,-2098.9558,13.8343,25.0);
    CreateDynamic3DTextLabel("Informações da Policia Civil\nAperte ENTER para acessar o menu",0xFF0000FF,1688.1190,-1351.0415,17.4297,25.0);
    CreateDynamic3DTextLabel("Informações do Governo\nAperte ENTER para acessar o menu",0xFF0000FF,361.8300,173.5363,1008.3828,25.0);
	CreateDynamic3DTextLabel("Informações dos Hitmans\nAperte ENTER para acessar o menu",0xFF0000FF,2281.0020,-2368.7363,13.5469,25.0);
    CreateDynamic3DTextLabel("Informações dos Repórteres\nAperte ENTER para acessar o menu",0xFF0000FF,750.9255,-1359.1901,13.5000,25.0);
    CreateDynamic3DTextLabel("Informações da Policia Federal\nAperte ENTER para acessar o menu",0xFF0000FF,859.4198, -1641.8197, 13.5540,25.0);
    CreateDynamic3DTextLabel("Informações da Groove Street\nAperte ENTER para acessar o menu",0xFF0000FF,2514.1301,-1691.2979,14.0460,25.0);
    CreateDynamic3DTextLabel("Informações da FARC\nAperte ENTER para acessar o menu",0xFF0000FF,400.0611,2539.5366,16.5448,25.0);
    CreateDynamic3DTextLabel("Informações dos Ballas\nAperte ENTER para acessar o menu",0xFF0000FF,1154.1490,-1185.1548,32.0275,25.0);
    CreateDynamic3DTextLabel("Informações dos Los Vagos\nAperte ENTER para acessar o menu",0xFF0000FF,2825.3916,-1170.2870,25.2235,25.0);
    CreateDynamic3DTextLabel("Informações do Seville Boulevard\nAperte ENTER para acessar o menu",0xFF0000FF,2247.3445,-1458.7847,24.0243,25.0);
	CreateDynamic3DTextLabel("Informações do The Triads\nAperte ENTER para acessar o menu",0xFF0000FF,2788.4028,-1627.9689,10.9272,25.0);
    CreateDynamic3DTextLabel("Informações dos Warlocks\nAperte ENTER para acessar o menu",0xFF0000FF,687.2863,-472.8064,16.5363,25.0);
    CreateDynamic3DTextLabel("Informações dos Sons Of Anarchy\nAperte ENTER para acessar o menu",0xFF0000FF,2477.7251,89.5832,26.7737,25.0);
    CreateDynamic3DTextLabel("Informações da P.R.F\nAperte ENTER para acessar o menu",0xFF0000FF, 219.2626,108.5960,1010.2118,7.0);
    CreateDynamic3DTextLabel("Informações do Estado Islâmico\nAperte ENTER para acessar o menu",0xFF0000FF, -308.2417,1538.4569,75.5625,7.0);

//----------
	CreateDynamic3DTextLabel("{FFFFFF}HQ dos Hitmans\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2281.2393,-2364.8765,13.5469,7);
	CreateDynamic3DTextLabel("{FFFFFF}Hospital de Los Santos\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1172.7867,-1323.3781,15.4007, 25.0);
	CreateDynamic3DTextLabel("{FFFFFF}Hospital de San Fierro\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,-2655.0955,639.4547,14.4531, 25.0);

    /*									Prisões (para advogados)                       */
	CreateDynamic3DTextLabel("{FFFFFF}Menu de Advogados\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ajustar um preso",0xFFFFFFF6,268.4232,77.5704,1001.0391,5.0);
	CreateDynamic3DTextLabel("{FFFFFF}Menu de Advogados\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ajustar um preso",0xFFFFFFF6,220.1862,115.3010,999.0156,5.0);
    CreateDynamic3DTextLabel("{FFFFFF}Menu de Advogados\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ajustar um preso",0xFFFFFFF6,198.5305,179.3016,1003.0312,5.0);//HQs ROTAm, swat, PF...
    Create3DTextLabel("{FFFFFF}Menu de Advogados\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para ajustar um preso",0xFFFFFFF6,338.0980,37.7896,1001.5156,5.0, 99);//Prisão La Sante

	/*									Traficantes                       */
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 2175.8381,-1716.1682,13.5265, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 2015.7886,-1028.5599,24.7981, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 1074.5594,-1889.5283,13.5469, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 2312.6016,-1223.0970,24.1370, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 360.3899,-1758.4163,5.6586, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 1394.4150,-914.6793,35.4005, 15.0);
	CreateDynamic3DTextLabel("{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para negociar com este traficante",0xFFFFFFF6, 1044.6611,-1231.4335,16.8792, 15.0);

	/*									Bares                       */
	CreateDynamic3DTextLabel("Rock Bar\nAperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,1044.2007,-1291.3794,13.7769, 25.0);
	CreateDynamicMapIcon(1044.2007,-1291.3794,13.7769, 49, 0xE6E6E6E6, -1, -1, -1, 250.0);
	CreateDynamicPickup(1484, 23, 1044.2007,-1291.3794,13.7769);
	CreateDynamic3DTextLabel("Conqui's Bar\nAperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,776.4116,-1036.1841,24.2753, 25.0);
	CreateDynamicMapIcon(776.4116,-1036.1841,24.2753, 49, 0xE6E6E6E6, -1, -1, -1, 250.0);
	CreateDynamicPickup(1484, 23, 776.4116,-1036.1841,24.2753);
	CreateDynamic3DTextLabel("Lone's Bar\nAperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFF6,2850.9463,-1532.4783,11.0991, 25.0);
 	CreateDynamicMapIcon(2850.9463,-1532.4783,11.0991, 49, 0xE6E6E6E6, -1, -1, -1, 250.0);
	CreateDynamicPickup(1484, 23, 2850.9463,-1532.4783,11.0991);

	/*						Carro Forte						*/
	CreateDynamic3DTextLabel("Entrega de dinheiro\n{FFFFFF}/entregardinheiro",0xDBED15FF, 1285.9120, -2048.8718, 58.918, 6.0);
	CreateDynamicPickup(1239, 23, 1285.9120, -2048.8718, 58.9185, -1);

	//  HQs de Organizações
	CreateDynamic3DTextLabel("Departamento da G.A.T.E\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar", 0xFFFFFFFF, -50.0843, -298.3511, 5.4297,25.0);
	CreateDynamic3DTextLabel("Departamento da ROTA\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar",0xFFFFFFFF, 2965.6311, -1963.1793, 11.1298,25.0);
	CreateDynamic3DTextLabel("Departamento da Polícia Civil\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar", 0xFFFFFFFF, 1684.5236, -1343.3313, 17.4368,40.0);
	CreateDynamic3DTextLabel("HQ da Máfia Cosa Nostra\n{FFFFFF}Aperte a tecla {00FFFF}ENTER {FFFFFF}para entrar", 0xFFFFFFFF, 475.6070, -1501.5156, 20.5379,40.0);


	/*				Actores do banco			*/
	CreateDynamic3DTextLabel("Banco\n{DBED15}/depositar /sacar /transferir {00FF00}/filiar", 0xFFFFFFF6, 2316.6206,-15.3675,26.7422, 10.0);
	CreateDynamic3DTextLabel("Banco\n{DBED15}/comprarouros /venderouros /transferirouros {FFF000}/trabalhar banco", 0xFFFFFFF6, 2316.6213, -7.2488, 26.7422, 10.0);

	actorBanco[0] = CreateDynamicActor(186, 2318.3064, -15.5078, 26.7496, 89.6586, true, 100.0, 10081);
	actorBanco[1] = CreateDynamicActor(240, 2318.3064, -7.3369, 26.7496, 90.5986, true, 100.0, 10081);

	actorBanco[2] = CreateDynamicActor(186, 2318.3064, -15.5078, 26.7496, 89.6586, true, 100.0, 10082);
	actorBanco[3] = CreateDynamicActor(240, 2318.3064, -7.3369, 26.7496, 90.5986, true, 100.0, 10082);

	actorBanco[4] = CreateDynamicActor(186, 2318.3064, -15.5078, 26.7496, 89.6586, true, 100.0, 10083);
	actorBanco[5] = CreateDynamicActor(240, 2318.3064, -7.3369, 26.7496, 90.5986, true, 100.0, 10083);

	/*				Actores da farmácia			*/
	CreateDynamic3DTextLabel("Farmácia\n{DBED15}/comprar remedio",0xFFFFFFF6, 604.0738, -601.3110, 985.6933, 5.0);

	actorFarmacia[0] = CreateDynamicActor(186, 604.127, -599.921, 985.693, 178.476, true, 100.0, 10013);
	actorFarmacia[1] = CreateDynamicActor(186, 604.127, -599.921, 985.693, 178.476, true, 100.0, 10014);
	actorFarmacia[2] = CreateDynamicActor(186, 604.127, -599.921, 985.693, 178.476, true, 100.0, 10015);
	actorFarmacia[3] = CreateDynamicActor(186, 604.127, -599.921, 985.693, 178.476, true, 100.0, 10016);

	CreateDynamicActor(186, 2318.3064, -15.5078, 26.7496, 89.6586, true, 100.0, 10006);

	/*				Elevadores Organizações			*/
	CreateDynamic3DTextLabel("Elevador\n{FFFFFF}Aperte 'ENTER' para descer",0xDBED15FF, 857.8478,-1620.2488,28.0000, 10);
	CreateDynamic3DTextLabel("Elevador\n{FFFFFF}Aperte 'ENTER' para subir",0xDBED15FF, 854.5922,-1631.0056,13.5547, 10);

	CreateDynamic3DTextLabel("Elevador\n{FFFFFF}Aperte 'ENTER' para subir",0xFFFFFFF6, 1650.6134, -1351.0118, 17.4295, 10);
	CreateDynamic3DTextLabel("Elevador\n{FFFFFF}Aperte 'ENTER' para descer",0xDBED15FF, 1672.1484, -1334.3336, 158.4766, 10);

	/*				Cativeiros			*/
	CreateDynamic3DTextLabel("Cativeiro\n{FFFFFF}Aperte 'ENTER' para entrar", 0xDBED15FF, 2919.8228,2117.9873,17.8955,5.0);
	CreateDynamicPickup(19133, 24, 2919.8228,2117.9873,17.8955);

	CreateDynamic3DTextLabel("Cativeiro\n{FFFFFF}Aperte 'ENTER' para entrar", 0xDBED15FF, 2811.0066,2919.7876,36.5046,5.0);
	CreateDynamicPickup(19133, 24, 2919.8228,2117.9873,17.8955);

	CreateDynamic3DTextLabel("Cativeiro\n{FFFFFF}Aperte 'ENTER' para entrar", 0xDBED15FF, 2007.0468,2910.1699,47.8231,5.0);
	CreateDynamicPickup(19133, 24, 2919.8228,2117.9873,17.8955);

	/*				Vender órgãos e retirar órgãos			*/
	CreateDynamic3DTextLabel("Vender órgãos\n{FFFFFF}Abra seu inventário e use o órgão que deseja vender", 0xDBED15FF, 939.4326, 2177.0520, 1011.0234,5.0);

	CreateDynamic3DTextLabel("Retirar órgãos\n{FFFFFF}Digite /retirarorgaos próximo á vitima aqui", 0xDBED15FF, 2561.0088,-1290.1510,1031.4219,5.0);
}
