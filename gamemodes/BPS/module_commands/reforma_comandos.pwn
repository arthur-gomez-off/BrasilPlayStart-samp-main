













CMD:vender(playerid, params[])
{
    if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /vender (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: peixe");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new idFish, string[128];

	if (strfind(params, "peixe", true) != -1)
	{
		if (!PlayerToPoint(100, playerid,-30.875, -88.9609, 1004.53)) return SendClientMessage(playerid, -1, "Você não está no 24/7.");

		if (sscanf(params, "s[25]d", null, idFish)) return SendClientMessage(playerid, -1, "Modo de uso: /vender peixe (slot do /peixes)");
	
		new price;
		if (idFish < 1 || idFish > 5) return SendClientMessage(playerid, -1, "O Número do peixe não pode ser inferior á 1 nem superior à 5 !");

		switch (idFish)
		{
			case 1:
			{
				if (Fishes[playerid][pWeight1] < 20) return SendClientMessage(playerid, -1, "O peixe que você selecionou precisa ter 20KGs ou mais.");
			

             	price = FishCost(playerid, Fishes[playerid][pFid1]);
             	price = price * Fishes[playerid][pWeight1];

				new skill = price / 100;
				new payout = (skill)*(5);
				price += payout;

 				GameTextForPlayer(playerid, "~g~Peixe~n~~r~Vendido", 3000, 1);
  				format(string, sizeof(string), "* Você vendeu seu %s com peso de %d, por $%d.", Fishes[playerid][pFish1],Fishes[playerid][pWeight1],price);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
				GivePlayerMoney(playerid, price);
				ClearFishID(playerid, 1);
			}
			case 2:
			{
				if (Fishes[playerid][pWeight2] < 20) return SendClientMessage(playerid, -1, "O peixe que você selecionou precisa ter 20KGs ou mais.");

       			price = FishCost(playerid, Fishes[playerid][pFid2]);
           		price = price * Fishes[playerid][pWeight2];

				new skill = price / 100;
				new payout = (skill)*(5);
			    price += payout;

                GameTextForPlayer(playerid, "~g~Peixe~n~~r~Vendido", 3000, 1);
                format(string, sizeof(string), "* Você vendeu %s com peso de %d, por $%d.", Fishes[playerid][pFish2],Fishes[playerid][pWeight2],price);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
				GivePlayerMoney(playerid, price);
				ClearFishID(playerid, 2);
		    }
		    case 3:
		    {
				if (Fishes[playerid][pWeight3] < 20) return SendClientMessage(playerid, -1, "O peixe que você selecionou precisa ter 20KGs ou mais.");
				
            	price = FishCost(playerid, Fishes[playerid][pFid3]);
                price = price * Fishes[playerid][pWeight3];

		        new skill = price / 100;
		        new payout = (skill)*(5);
		        price += payout;

                GameTextForPlayer(playerid, "~g~Peixe~n~~r~Vendido", 3000, 1);
                format(string, sizeof(string), "* Você vendeu %s com peso de %d, por $%d.", Fishes[playerid][pFish3],Fishes[playerid][pWeight3],price);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
				GivePlayerMoney(playerid, price);
				ClearFishID(playerid, 3);
		    }
		    case 4:
			{
		        if (Fishes[playerid][pWeight4] < 20) return SendClientMessage(playerid, -1, "O peixe que você selecionou precisa ter 20KGs ou mais.");
		        
            	price = FishCost(playerid, Fishes[playerid][pFid4]);
                price = price * Fishes[playerid][pWeight4];

			    new skill = price / 100;
			    new payout = (skill)*(5);
			    price += payout;

				GameTextForPlayer(playerid, "~g~Peixe~n~~r~Vendido", 3000, 1);
        		format(string, sizeof(string), "* Você vendeu %s com peso de %d, por $%d.", Fishes[playerid][pFish4],Fishes[playerid][pWeight4],price);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
				GivePlayerMoney(playerid, price);
				ClearFishID(playerid, 4);
			}
			case 5:
			{
				if (Fishes[playerid][pWeight5] < 20) return SendClientMessage(playerid, -1, "O peixe que você selecionou precisa ter 20KGs ou mais.");
				
 				price = FishCost(playerid, Fishes[playerid][pFid5]);
    			price = price * Fishes[playerid][pWeight5];

			    new skill = price / 100;
			  	new payout = (skill)*(5);
				price += payout;

   				GameTextForPlayer(playerid, "~g~Peixe~n~~r~Vendido", 3000, 1);
 				format(string, sizeof(string), "* Você vendeu %s com peso de %d, por $%d.", Fishes[playerid][pFish5],Fishes[playerid][pWeight5],price);
				SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
				GivePlayerMoney(playerid, price);
				ClearFishID(playerid, 5);
			}
		}
		Fishes[playerid][pLastFish] = 0;
		Fishes[playerid][pFishID] = 0;
	}
	else
	{
		SendClientMessage(playerid, -1, "Modo de uso: /vender (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: peixe");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
	}
	return true;
}
	
CMD:portamalas(playerid, params[])
{
    if (isnull(params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /portamalas (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: info | colocardroga | colocarmaterial | colocarcolete | guardararma");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: pegarcolete | pegardroga | pegarmaterial | pegararma");
	    
	    if (IsACop(playerid)) SendClientMessage(playerid, COLOR_GRAD1, "NOMES (Apenas policiais): revistar | apreender");
	    
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	if(gettime() < GetPVarInt(playerid, #VarFlood17)) return SendClientMessage(playerid, COLOR_GRAD1, #Você não pode usar este comando com tanta frequencia);
	SetPVarInt(playerid, #VarFlood17, gettime() + 2);

	new counter = 0;
	new result;

	for(new i; i != MAX_VEHICLES; ++i)
 	{
        new dist = CheckPlayerDistanceToVehicle(3.5, playerid, i);
	    if(dist)
		{
	 		result = i;
		   	counter++;
		}
	}

	if (GetVehicleSpeed(result) > 15 && VeiculoOcupado(result))
		SendClientMessage( playerid , COLOR_GRAD1 , "Você não pode abrir o porta-malas do carro em movimento!" ) ;

	new thestring[128];
	if (!strcmp(params, "info", true))
	{
 		switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

			case 1:
			{
		    	if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

				MEGAString[0] = EOS;

				strcat(MEGAString, "|_______ Porta-malas do carro _______|\n\n");

				strcat(MEGAString, "ARMAS:\n");
				for(new slot = 1; slot != MAX_TRUNK_SLOTS; slot++)
				{
				    new gunname[100];
				    if(vehTrunk[result][slot] != 0){

						GetWeaponName(vehTrunk[result][slot], gunname, sizeof(gunname));
				        format(thestring, sizeof(thestring), "| Slot %i: %s (Munição: %i)\n", slot, gunname, vehTrunkAmmo[result][slot]);
				      	strcat(MEGAString, thestring);
				    }
					else
					{
						format(thestring, sizeof(thestring), "| Slot %i: Vazio (Munição: Nenhuma)\n", slot);
				        strcat(MEGAString, thestring);
				    }
				}
				strcat(MEGAString, "\nOUTROS:\n");
				format(thestring, sizeof(thestring), "| Colete: %f%\n", vehTrunkArmour[result]);
				strcat(MEGAString, thestring);
				format(thestring, sizeof(thestring), "| Drogas: %d\n", vehTrunkDroga[result]);
				strcat(MEGAString, thestring);
				format(thestring, sizeof(thestring), "| Materiais: %d\n\n", vehTrunkMaterial[result]);
				strcat(MEGAString, thestring);
				strcat(MEGAString, "|_______________________________|");

	   			ShowPlayerDialog(playerid, 8724, DIALOG_STYLE_MSGBOX, "--PORTA-MALAS--", MEGAString, "Informado","");
	               
				format(thestring, sizeof(thestring), "%s abriu o porta-malas e checou o mesmo", PlayerName[playerid]);
	          	SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
			}
			default: return SendClientMessage(playerid, -1, "Foram encontrados mais de um carro nas proximidades.");
		}
		return true;
	}
	else if (!strcmp(params, "colocarcolete", true))
	{
		switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

			case 1:
	    	{
		  		if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

	     		if (GetPlayerArmourEx(playerid) != 0)
				{
                	vehTrunkArmour[result] += GetPlayerArmourEx(playerid);
					SetPlayerArmour(playerid, 0);
		     		format(thestring, sizeof(thestring), "%s tirou o colete e colocou no porta-malas do carro.", PlayerName[playerid]);
		     		SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		         	return true;
      			}
   				else return SendClientMessage(playerid, -1, "Você não tem nenhum colete ");
     		}
		    default: return SendClientMessage(playerid, -1, "encontrado mais de um carro na faixa");
		}
	}
	else if (!strcmp(params, "colocardroga", true))
	{
		switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

	    	case 1:
			{
				if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

				if(PlayerInfo[playerid][pDrogas] != 0)
		  		{
		      		vehTrunkDroga[result] += PlayerInfo[playerid][pDrogas];
		       		PlayerInfo[playerid][pDrogas] = 0;

		         	format(thestring, sizeof(thestring), "%s colocou todas suas drogas no porta-malas do carro.", PlayerName[playerid]);
					SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		    	}
		 		else return SendClientMessage(playerid, -1, "Você não tem nenhuma droga para por no porta-malas.");
     		}
    		default: return SendClientMessage(playerid, -1, "Encontrado mais de um carro na proximidade.");
		}
		return true;
	}
	else if (!strcmp(params, "pegarcolete", true))
	{
		switch(counter)
		{
		 	case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

			case 1:
			{
		    	if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

		   		if(vehTrunkArmour[result] != 0)
				{
					new Float:restanteColete = 100.0 - GetPlayerArmourEx(playerid);

		        	vehTrunkArmour[result] -= restanteColete;

              		SetPlayerArmour(playerid, GetPlayerArmourEx(playerid) + restanteColete);

		       		format(thestring, sizeof(thestring), "%s Pegou o colete de dentro do carro e colocou.", PlayerName[playerid]);
		       		SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		    		return true;
		     	}
		   		else return SendClientMessage(playerid, -1, "Não há nenhum colete no porta-malas do carro! ");
			}
		 	default: return SendClientMessage(playerid, -1, "Encontrado mais de um carro na proximidade.");
		}
		return true;
	}
	else if (!strcmp(params, "pegardroga", true))
	{
		switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

			case 1:
			{
		    	if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

		    	if(vehTrunkDroga[result] != 0)
				{
		         	PlayerInfo[playerid][pDrogas] += vehTrunkDroga[result];
		   			vehTrunkDroga[result] = 0;


		          	format(thestring, sizeof(thestring), "%s Pegou as drogas de dentro do carro e colocou no bolso.", PlayerName[playerid]);
		          	SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
		       		return true;
				}
			   	else return SendClientMessage(playerid, -1, "Não há nenhum colete no porta-malas do carro! ");
			}
		  	default: return SendClientMessage(playerid, -1, "Encontrado mais de um carro na proximidade.");
		}
		return true;
	}
	else if (!strcmp(params, "guardararma", true))
	{
		switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Você não está perto de nenhum carro !");

		   	case 1:
			{
		    	if (vehTrunkCounter[result] != (MAX_TRUNK_SLOTS-1))
				{
		         	if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro");

					if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

					new gunname[100];
     				new gunID = GetPlayerWeapon(playerid);
               		new gunAmmo = GetPlayerAmmo(playerid);

				    if(gunID != 0 && gunAmmo != 0)
					{
                   		GetWeaponName(gunID, gunname, sizeof(gunname));
                    	vehTrunkCounter[result]++;
                      	vehTrunk[result][vehTrunkCounter[result]] = gunID;
                       	vehTrunkAmmo[result][vehTrunkCounter[result]] = gunAmmo;
                       	format(thestring, sizeof(thestring), "Você guardou uma %s (Munição: %i) no porta-mala do carro.", gunname, gunAmmo);
                      	SendClientMessage(playerid, COLOR_WHITE, thestring);
                       	RemovePlayerWeapon(playerid, gunID);
                      	format(thestring, sizeof(thestring), "* %s abre o porta-malas e guarda armas.", PlayerName[playerid]);
                       	SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
                		return true;
            		}
				}
			 	else return SendClientMessage(playerid, -1, "Porta-mala cheio");
			}
			default: return SendClientMessage(playerid, -1, "Foi encontrado mais de um carro nesse raio");
		}
		return true;
	}
	else if (!strcmp(params, "pegararma", true))
	{
	    switch(counter)
		{
			case 0: return SendClientMessage(playerid, -1, "Você não está perto de nenhum carro !");

			case 1:
			{
				if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro");

				if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

				if(vehTrunkCounter[result] != 0)
				{
					new gunName[100];

					GivePlayerWeapon(playerid, vehTrunk[result][vehTrunkCounter[result]], vehTrunkAmmo[result][vehTrunkCounter[result]]);
			  		GetWeaponName(vehTrunk[result][vehTrunkCounter[result]], gunName, sizeof(gunName));
					format(thestring, sizeof(thestring), "Você pegou uma %s (Munição: %i) do porta-mala do veiculo.", gunName, vehTrunkAmmo[result][vehTrunkCounter[result]]);
			  		SendClientMessage(playerid, COLOR_WHITE, thestring);
	    			vehTrunk[result][vehTrunkCounter[result]] = '\0';
					vehTrunkAmmo[result][vehTrunkCounter[result]] = '\0';
	   				vehTrunkCounter[result]--;
			   		format(thestring, sizeof(thestring), "* %s abre o porta-malas e retira armas.", PlayerName[playerid]);
			   		SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
			  		return true;
				}
				else return SendClientMessage(playerid, -1, "Porta-mala vazio ! ");
			}
			default: SendClientMessage(playerid, -1, "Foi encontrado mais de um carro nesse raio");
		}
		return true;
	}
	else if (!strcmp(params, "apreender", true))
	{
		if(IsACop(playerid))
		{
			switch(counter)
			{
				case 0: return SendClientMessage(playerid, -1, "Você não está perto de nenhum carro !");

		       	case 1:
				{
		        	new count = 0;
		        	
		     		if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode apreender o que está no porta-malas de dentro do carro");
 
					if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

      				if(vehTrunkCounter[result] != 0)
					{
						new gunName[100];
			        	GetWeaponName(vehTrunk[result][vehTrunkCounter[result]], gunName, sizeof(gunName));
			        	GivePlayerWeapon(playerid, vehTrunk[result][vehTrunkCounter[result]], vehTrunkAmmo[result][vehTrunkCounter[result]]);
			        	format(thestring, sizeof(thestring), "Você apreendeu uma %s (Munição: %i) do porta-mala do veiculo.", gunName, vehTrunkAmmo[result][vehTrunkCounter[result]]);
			          	SendClientMessage(playerid, COLOR_WHITE, thestring);
			     		vehTrunk[result][vehTrunkCounter[result]] = '\0';
			  			vehTrunkAmmo[result][vehTrunkCounter[result]] = '\0';
			       		vehTrunkCounter[result]--;
			        	count = 1;
			      	}
			   		if(vehTrunkMaterial[result] != 0){

						PlayerInfo[playerid][pMats] += vehTrunkMaterial[result];
			  			vehTrunkMaterial[result] = 0;
                		count = 1;
			    	}
			  		if(vehTrunkDroga[result] != 0)
					{

						PlayerInfo[playerid][pDrogas] += vehTrunkDroga[result];
						vehTrunkDroga[result] = 0;

						count = 1;
					}
					if (count)
					{
						format(thestring, sizeof(thestring), "Policial: %s apreendeu algum item suspeito do porta-malas.", PlayerName[playerid]);
			   			SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
					}
		       		else return SendClientMessage(playerid, -1, "O porta-malas não contém um item suspeito ! ");
		       	}
		       	
		       	default: return SendClientMessage(playerid, -1, "Foi encontrado mais de um carro nesse raio");
			}
		}
		else return SendClientMessage(playerid, -1, "Você não é um policial.");
	}
	else if (!strcmp(params, "revistar", true))
	{
		if (IsACop(playerid))
		{
			switch(counter)
			{
		   		case 0: return SendClientMessage(playerid, -1, "Nenhum carro com porta-malas perto de você.");

		    	case 1:
				{
		       		if (IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Você não pode abrir o porta-malas de dentro do carro.");

					if (!IsACar(result)) return SendClientMessage(playerid, -1, "Este veiculo não possui um porta-malas !.");

					MEGAString[0] = EOS;
					strcat(MEGAString, "|_______ Porta-malas do carro _______|\n\n");

					strcat(MEGAString, "ARMAS:\n");
					for(new slot = 1; slot != MAX_TRUNK_SLOTS; slot++)
					{
						new gunname[100];
						if(vehTrunk[result][slot] != 0)
						{
							GetWeaponName(vehTrunk[result][slot], gunname, sizeof(gunname));
						    format(thestring, sizeof(thestring), "| Slot %i: %s (Munição: %i)\n", slot, gunname, vehTrunkAmmo[result][slot]);
							strcat(MEGAString, thestring);
						}
						else
						{
							format(thestring, sizeof(thestring), "| Slot %i: Vazio (Munição: Nenhuma)\n", slot);
					        strcat(MEGAString, thestring);
					    }
					}
					strcat(MEGAString, "\nOUTROS:\n");
					format(thestring, sizeof(thestring), "| Colete: %f%\n", vehTrunkArmour[result]);
					strcat(MEGAString, thestring);
					format(thestring, sizeof(thestring), "| Drogas: %d\n", vehTrunkDroga[result]);
					strcat(MEGAString, thestring);
					format(thestring, sizeof(thestring), "| Materiais: %d\n\n", vehTrunkMaterial[result]);
					strcat(MEGAString, thestring);
					strcat(MEGAString, "|_______________________________|");

					ShowPlayerDialog(playerid, 8724, DIALOG_STYLE_MSGBOX, "--PORTA-MALAS--", MEGAString, "Informado","");

	             	format(thestring, sizeof(thestring), "*Policial: %s revistou o porta-malas do veículo.", PlayerName[playerid]);
    	        	SendClientMessageInRange(30.0, playerid, thestring, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
					return true;
		 		}
				default: return SendClientMessage(playerid, -1, "Encontrado mais de um carro na proximidade.");
			}
		}
		else
		{
			return SendClientMessage(playerid, -1, "Você não e um policial! ");
		}
	}
	else
	{
		SendClientMessage(playerid, -1, "Modo de uso: /portamalas (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: info | colocardroga | colocarmaterial | colocarcolete | guardararma");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: pegarcolete | pegardroga | pegarmaterial | pegararma");

	    if (IsACop(playerid)) SendClientMessage(playerid, COLOR_GRAD1, "NOMES (Apenas policiais): revistar | apreender");

 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
	}
	return true;
}

CMD:beber(playerid, params[])
{
	if(IsAtBar(playerid) || IsPlayerInAgua(playerid))
	{
		if (PlayerInfo[playerid][pDorgado2] >= 70)
		{
 			PlayerInfo[playerid][pDoenca] = 4;
	        PlayerInfo[playerid][pDorgado2] = 0;
	        SendClientMessage(playerid, COLOR_GRAD2, "* Você está infectado com cirrose, vá até um hospital se tratar !");
	        return true;
		}
		
		new string[128];
		if (PlayerDrunk[playerid] < 10)
		{
	      	if (PlayerInfo[playerid][pDoenca] == 4) return SendClientMessage(playerid, -1, "* Você está com cirrose, vá até um hospital se tratar !");

	      	new Float:health;
	      	
	      	if (isnull(params))
			{
			    SendClientMessage(playerid, -1, "Modo de uso: /beber (nome)");
			    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: cerveja | vodka | whisky | coca-cola | agua");
		 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
				return true;
			}
	      	
			if (!strcmp(params, "cerveja", true))
			{
				GivePlayerMoney(playerid, - 3);
				PlayerDrunk[playerid] += 1;
				PlayerInfo[playerid][pDorgado2] += 2;
				
				if (PlayerDrunk[playerid] >= 5) GameTextForPlayer(playerid, "~w~Voce Esta~n~~p~Tonto~n~~g~beba agua ou coca-cola", 3500, 1);
				
				SetPlayerDrunkLevel(playerid, GetPlayerDrunkLevel(playerid) + 3000);
				ApplyAnimation(playerid, "FOOD","EAT_Vomit_P",3.0,0,0,0,0,0);
				giveSede(playerid, 2.0);
				if(GetPlayerHealth(playerid, health) < 100)
				{
				    SetPlayerHealth(playerid, health + 15.0);
				}
			}
			else if (!strcmp(params, "vodka", true))
			{
			    GivePlayerMoney(playerid, - 5);
			    PlayerDrunk[playerid] += 2;
			    PlayerInfo[playerid][pDorgado2] += 2;
			    SetPlayerDrunkLevel(playerid, GetPlayerDrunkLevel(playerid) + 3000);
			    ApplyAnimation(playerid, "FOOD","EAT_Vomit_P",3.0,0,0,0,0,0);
				giveSede(playerid, 2.0);
				if(PlayerDrunk[playerid] >= 5) { GameTextForPlayer(playerid, "~w~Voce Esta~n~~p~Tonto~n~~g~beba agua ou coca-cola", 3500, 1); }
				if(GetPlayerHealth(playerid, health) < 100)
				{
				    SetPlayerHealth(playerid, health + 25.0);
				}
			}
			else if (!strcmp(params, "whisky", true))
			{
				GivePlayerMoney(playerid, - 10);
				PlayerDrunk[playerid] += 3;
				PlayerInfo[playerid][pDorgado2] += 2;
				SetPlayerDrunkLevel(playerid, GetPlayerDrunkLevel(playerid) + 3000);
				ApplyAnimation(playerid, "FOOD","EAT_Vomit_P",3.0,0,0,0,0,0);
				giveSede(playerid, 2.0);
				if(PlayerDrunk[playerid] >= 5) { GameTextForPlayer(playerid, "~w~Voce Esta~n~~p~Tonto~n~~g~beba agua ou coca-cola", 3500, 1); }
				if(GetPlayerHealth(playerid, health) < 100)
				{
				    SetPlayerHealth(playerid, health + 27.0);
				}
			}
			else if (!strcmp(params, "coca-cola", true))
			{
				GivePlayerMoney(playerid, - 2);
				if(GetPlayerHealth(playerid, health) < 100)
				{
					SetPlayerHealth(playerid, health + 5.0);
					SetPlayerDrunkLevel(playerid, 0);
					PlayerDrunk[playerid] = 0;
					PlayerDrunkTime[playerid] = 0;
					SetPlayerDrunkLevel (playerid, 0);
					giveSede(playerid, 5.0);
				}
			}
			else if (!strcmp(params, "agua", true))
			{
			    GivePlayerMoney(playerid, - 1);
			    if(GetPlayerHealth(playerid, health) < 100)
				{
				    SetPlayerHealth(playerid, health + 5.0);
					SetPlayerDrunkLevel(playerid, 0);
					PlayerDrunk[playerid] = 0;
				    PlayerDrunkTime[playerid] = 0;
				    SetPlayerDrunkLevel (playerid, 0);
				    giveSede(playerid, 20.0);
				}
			}
			else
			{
			    SendClientMessage(playerid, COLOR_WHITE, "Bebida desconhecida.");
			    return true;
			}
			format(string, sizeof(string), "* %s bebeu um(a) %s.", PlayerName[playerid] ,x_nr);
			SetPlayerSpecialAction(playerid,SPECIAL_ACTION_DRINK_BEER);
			SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
    	}
	    else
	    {
	 		SendClientMessage(playerid, COLOR_GREY, "   Você não pode beber mais, Você vomitou...!");
			SetPlayerDrunkLevel(playerid, GetPlayerDrunkLevel(playerid) + 3000);
	       	new Float:x, Float:y, Float:z;
	   		GetPlayerPos(playerid, x, y, z);
	      	SoundInRange(32201, 20.0, x, y, z);

			format(string, sizeof(string), "* %s acaba de vomitar...", PlayerName[playerid]);
			SendClientMessageInRange(30.0, playerid, string, COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE,COLOR_PURPLE);
      		ApplyAnimation(playerid,"FOOD","EAT_Vomit_P",4.1,0,1,1,1,0,1);
			return true;
		}
	}
 	else return SendClientMessage(playerid, -1, "Você não está em um bar ou na pia de uma casa!");

	return true;
}
	
CMD:servico(playerid, params[])
{
    if (gettime() < GetPVarInt(playerid, #VarFloodServico)) return SendClientMessage(playerid, -1, "Aguarde um minuto para solicitar novamente.");

    if (isnull(params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /servico (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: taxi | mecanico | bombeiro | pizza | mercenario");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}

	new string[128];
	
	if (!strcmp(params, "taxi", true))
	{
		if (TransportDuty[playerid] > 0) return SendClientMessage(playerid, -1, "Você não pode chamar taxi no momento!");

		format(string, sizeof(string), "** %s está solicitando um taxi. (use /aceitar taxi) para aceitar a chamada!", PlayerName[playerid]);
		EmpregoMensagem(TEAM_AZTECAS_COLOR, string, 42);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você solicitou um taxista, aguarde, verifique se tem algum online: /taxistas");
		TaxiCall = playerid;
		SetPVarInt(playerid, #VarFloodServico, gettime() + 10);
	}
	else if (!strcmp(params, "mercenario", true))
	{
	    format(string, sizeof(string), "** %s Necessita de um Mercenário. (Use /aceitar cliente - Para Aceitar a Chamada)", PlayerName[playerid]);
		SendFamilyMessage(25, TEAM_AZTECAS_COLOR, string), SendFamilyMessage(28, TEAM_AZTECAS_COLOR, string);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você chamou um Mercenário, espere a resposta...");
		MercenarioCall = playerid;
		SetPVarInt(playerid, #VarFloodServico, gettime() + 10);
	}
	else if (!strcmp(params, "pizza", true))
	{
		format(string, sizeof(string), "** %s Necessita de uma pizza. (Use /aceitar entrega - Para Aceitar a Chamada)", PlayerName[playerid]);
		EmpregoMensagem(TEAM_AZTECAS_COLOR, string, 20);
 		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você chamou um entregador de Pizza, espere a resposta...");
		PizzaCall = playerid;
		SetPVarInt(playerid, #VarFloodServico, gettime() + 10);
	}
	else if (!strcmp(params, "bombeiro", true))
	{
	    format(string, sizeof(string), "** %s Necessita de Bombeiros. (Use /aceitar bombeiro - Para aceitar a chamada)", PlayerName[playerid]);
		EmpregoMensagem(TEAM_AZTECAS_COLOR, string, 41);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você chamou os Bombeiros.... Agora espere por resposta.");
		BombCall = playerid;
		SetPVarInt(playerid, #VarFloodServico, gettime() + 10);
	}
	else if (!strcmp(params, "policia", true))
	{
		if (OcorrenciaInfo[playerid][ocorrenciaID] == INVALID_PLAYER_ID)
			return SendClientMessage(playerid, -1, "Você já abriu uma ocorrência, aguarde atenderem seu chamado.");

		atendimentoPolicial[playerid] = true;

		format(string, sizeof(string), "Atendente 190(505) diz: %s, digite o assunto da ocorrência.", PlayerName[playerid]);
		SendClientMessageInRange(35.0, playerid, string, COLOR_FADE1, COLOR_FADE2, COLOR_FADE3, COLOR_FADE4, COLOR_FADE5);
	}
	else if (!strcmp(params, "mecanico", true))
	{
 		format(string, sizeof(string), "** %s Necessita de um Mecanico. (Use /aceitar mecanico - Para aceitar a chamada)", PlayerName[playerid]);
		EmpregoMensagem(TEAM_AZTECAS_COLOR, string, 5);
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "* Você chamou um Mecanico... Agora espere por uma resposta.");
		MechanicCall = playerid;
		SetPVarInt(playerid, #VarFloodServico, gettime()+10);
	}
	else
	{
		SendClientMessage(playerid, -1, "Modo de uso: /servico (nome)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: taxi | mecanico | bombeiro | pizza | mercenario");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
	}
	return true;
}
	
CMD:retirar(playerid, params[])
{
    if ((!IsACop(playerid) and OnDuty[playerid] != 1) && !IsAGOV(playerid)) return SendClientMessage(playerid, -1, "Você não é um policial ou não está fardado.");
    
    if (PlayerInfo[playerid][pCargo] < 2) return SendClientMessage(playerid, -1, "Você precisa de cargo 2 ou maior para usar esse comando.");

	if (sscanf(params, "s[128]", params))
	{
	    SendClientMessage(playerid, -1, "Modo de uso: /retirar (nome) (id do jogador)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: motorista | piloto | marujo | portearmas | armas | drogas | materiais");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
		return true;
	}
	
	new string[128], null[25], idPlayer;

    if (strfind(params, "motorista", true) != -1)
    {
		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar motorista (id do jogador)");
		
		if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");
    
        format(string, sizeof(string), "* %s, %s retirou a licença de motorista de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);
		
		ResetAllItensType(idPlayer, ITEM_TYPE_MOTORISTA);
	}
	else if (strfind(params, "piloto", true) != -1)
    {
		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar piloto (id do jogador)");
		
		if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou a licença de piloto de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		ResetAllItensType(idPlayer, ITEM_TYPE_PILOTO);
	}
	else if (strfind(params, "portearmas", true) != -1)
    {
		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar portearmas (id do jogador)");
		
		if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou o porte de armas de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		PlayerInfo[idPlayer][pGunLic] = 0;
	}
	else if (strfind(params, "marujo", true) != -1)
    {
        if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar marujo (id do jogador)");
        
        if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou a licença de navegação de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		ResetAllItensType(idPlayer, ITEM_TYPE_MARUJO);
	}
	else if (strfind(params, "armas", true) != -1)
    {
		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar armas (id do jogador)");
		
		if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou as armas de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		ResetPlayerWeapons(idPlayer);
	}
	else if (strfind(params, "drogas", true) != -1)
    {
    	if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar drogas (id do jogador)");
    	
    	if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou as drogas de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		PlayerInfo[idPlayer][pDrogas] = 0;
		PlayerInfo[idPlayer][pDrogas2] = 0;
		PlayerInfo[idPlayer][pDrogas3] = 0;
	}
	else if (strfind(params, "materiais", true) != -1)
    {
 		if (sscanf(params, "s[25]d", null, idPlayer)) return SendClientMessage(playerid, -1, "Modo de uso: /retirar materiais (id do jogador)");
 		
 		if (!ProxDetectorS(8.0, playerid, idPlayer)) return SendClientMessage(playerid, -1, "Você não está próximo ao jogador.");

        format(string, sizeof(string), "* %s, %s retirou os materiais de %s.", GetPlayerCargo(playerid), PlayerName[playerid], PlayerName[idPlayer]);
		SendClientMessageInRange(25.0, playerid, string, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT, COR_ACAOCHAT);

		PlayerInfo[idPlayer][pMats] = 0;
	}
	else
	{
		SendClientMessage(playerid, -1, "Modo de uso: /retirar (nome) (id do jogador)");
	    SendClientMessage(playerid, COLOR_GRAD1, "NOMES: motorista | piloto | marujo | portearmas | armas | drogas | materiais");
 		SendClientMessage(playerid, COLOR_GRAD1, "_________________________________________________");
	}
	return true;
}
