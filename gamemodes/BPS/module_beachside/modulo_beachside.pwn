// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------
// Example Filterscript for the new LS BeachSide Building with Elevator
// --------------------------------------------------------------------
// Original elevator code by Zamaroht in 2010
//
// Updated by Kye in 2011
// * Added a sound effect for the elevator starting/stopping
//
// Edited by Matite in January 2015
// * Added code to remove the existing building, add the new building and
//   adapted the elevator code so it works in this new building
//
// Updated to v1.02 by Matite in February 2015
// * Added code for the new car park object and edited the elevator to
//   include the car park
//
// This script creates the new LS BeachSide building object, removes the
// existing GTASA building object, adds the new car park object and creates
// an elevator that can be used to travel between all levels.
//
// You can un-comment the OnPlayerCommandText callback below to enable a simple
// teleport command (/lsb) that teleports you to the LS BeachSide building.
//
// Warning...
// This script uses a total of:
// * 34 objects = 1 for the elevator, 2 for the elevator doors, 28 for the elevator
//   floor doors, 1 for the building (replacement LS BeachSide building), 1 for the
//   interior floors object and 1 for the underground car park object
// * 15 3D Text Labels = 14 on the floors and 1 in the elevator
// * 1 dialog (for the elevator - dialog ID 877)
// -----------------------------------------------------------------------------
// -----------------------------------------------------------------------------

// -----------------------------------------------------------------------------
// Defines
// -------

// Movement speed of the elevator
#define ELEVATOR_SPEED_B      (5.0)

// Movement speed of the doors
#define DOORS_SPEED_B         (5.0)

// Time in ms that the elevator will wait in each floor before continuing with the queue...
// be sure to give enough time for doors to open
#define ELEVATOR_WAIT_TIME_B  (5000)

// Dialog ID for the LS BeachSide elevator dialog
#define DIALOG_ID_B           (877)

// Position defines
#define X_DOOR_R_OPENED_B     (289.542419)
#define X_DOOR_L_OPENED_B     (286.342407)
#define Y_DOOR_R_OPENED_B     (-1609.640991)
#define Y_DOOR_L_OPENED_B     (-1609.076049)

#define X_FDOOR_R_OPENED_B    (289.492431)
#define X_FDOOR_L_OPENED_B    (286.292419)
#define Y_FDOOR_R_OPENED_B    (-1609.870971)
#define Y_FDOOR_L_OPENED_B    (-1609.306030)

#define GROUND_Z_COORD_B      (18.755348)     // (33.825077)
#define X_ELEVATOR_POS_B      (287.942413)
#define Y_ELEVATOR_POS_B      (-1609.341064)

// Elevator state defines
#define ELEVATOR_STATE_IDLE_B     (0)
#define ELEVATOR_STATE_WAITING_B  (1)
#define ELEVATOR_STATE_MOVING_B   (2)

// Invalid floor define
#define INVALID_FLOOR_B           (-1)

// Used for chat text messages
#define COLOR_MESSAGE_YELLOW_B        0xFFDD00AA

// -----------------------------------------------------------------------------
// Constants
// ---------

// Elevator floor names for the 3D text labels
new FloorNames_B[14][] =
{
	"Estacionamento",
	"Térreo",
	"Primeiro Andar",
	"Segundo Andar",
	"Terceiro Andar",
	"Quarto Andar",
	"Quinto Andar",
	"Sexto Andar",
	"Sétimo Andar",
	"Oitavo Andar",
	"Nono Andar",
	"Décimo Andar",
	"Décimo Primeiro Andar",
	"Décimo Segundo Andar"
};

// Elevator floor Z heights
static Float:FloorZOffsets_B[14] =
{
    0.0, 		// Car Park
    15.069729,  // Ground Floor
    29.130733,	// First Floor
    33.630733,  // Second Floor = 29.130733 + 4.5
    38.130733,  // Third Floor = 33.630733 + 4.5
    42.630733,  // Fourth Floor = 38.130733 + 4.5
    47.130733,  // Fifth Floor = 42.630733 + 4.5
    51.630733,  // Sixth Floor = 47.130733 + 4.5
    56.130733,  // Seventh Floor = 51.630733 + 4.5
    60.630733,  // Eighth Floor = 56.130733 + 4.5
    65.130733,  // Ninth Floor = 60.630733 + 4.5
    69.630733,  // Tenth Floor = 65.130733 + 4.5
    74.130733,  // Eleventh Floor = 69.630733 + 4.5
    78.630733,  // Twelfth Floor = 74.130733 + 4.5
};

// -----------------------------------------------------------------------------
// Variables
// ---------

// Stores the created object numbers of the elevator, the elevator doors and
// the elevator floor doors so they can be destroyed when the filterscript
// is unloaded
new Obj_Elevator_B, Obj_Elevator_BDoors_B[2], Obj_FloorDoors_B[14][2];

// Stores a reference to the 3D text labels used on each floor and inside the
// elevator itself so they can be detroyed when the filterscript is unloaded
new Text3D:Label_Elevator_B, Text3D:Label_Floors_B[14];

// Stores the current state of the elevator (ie ELEVATOR_STATE_IDLE_B,
// ELEVATOR_STATE_WAITING_B or ELEVATOR_STATE_MOVING_B)
new ElevatorState_B;

// Stores the current floor the elevator is on or heading to... if the value is
// ELEVATOR_STATE_IDLE_B or ELEVATOR_STATE_WAITING_B this is the current floor. If
// the value is ELEVATOR_STATE_MOVING_B then it is the floor it's moving to
new	ElevatorFloor_B;

// Stores the elevator queue for each floor
new ElevatorQueue_B[14];

// Stores who requested the floor for the elevator queue...
// FloorRequestedBy_B[floor_id] = playerid;  (stores who requested which floor)
new	FloorRequestedBy_B[14];

// Used for a timer that makes the elevator move faster after players start
// surfing the object
new ElevatorBoostTimer_B;

// -----------------------------------------------------------------------------
// Function Forwards
// -----------------

// Public:
forward CallElevator_B(playerid, floorid);    // You can use INVALID_PLAYER_ID too.
forward ShowElevatorDialog_B(playerid);

// Private:
forward Elevator_Initialize_B();
forward Elevator_Destroy_B();

forward Elevator_OpenDoors_B();
forward Elevator_CloseDoors_B();
forward Floor_OpenDoors_B(floorid);
forward Floor_CloseDoors_B(floorid);

forward Elevator_MoveToFloor_B(floorid);
forward Elevator_Boost_B(floorid);        	// Increases the elevator speed until it reaches 'floorid'.
forward Elevator_TurnToIdle_B();

forward ReadNextFloorInQueue_B();
forward RemoveFirstQueueFloor_B();
forward AddFloorToQueue_B(floorid);
forward IsFloorInQueue_B(floorid);
forward ResetElevatorQueue_B();

forward DidPlayerRequestElevator_B(playerid);

forward Float:GetElevatorZCoordForFloor_B(floorid);
forward Float:GetDoorsZCoordForFloor_B(floorid);

// -----------------------------------------------------------------------------
// Callbacks
// ---------

// ------------------------ Functions ------------------------
stock Elevator_Initialize_B()
{
	// Create the elevator and elevator door objects
	Obj_Elevator_B 			= CreateObject(18755, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GROUND_Z_COORD_B, 0.000000, 0.000000, 80.000000);
	Obj_Elevator_BDoors_B[0] 	= CreateObject(18757, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GROUND_Z_COORD_B, 0.000000, 0.000000, 80.000000);
	Obj_Elevator_BDoors_B[1] 	= CreateObject(18756, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GROUND_Z_COORD_B, 0.000000, 0.000000, 80.000000);

	// Create the 3D text label for inside the elevator
	Label_Elevator_B = Create3DTextLabel("{CCCCCC}Aperte '{FFFFFF}ENTER{CCCCCC}' para usar o elevador", 0xCCCCCCAA, X_ELEVATOR_POS_B + 1.6, Y_ELEVATOR_POS_B - 1.85, GROUND_Z_COORD_B - 0.4, 4.0, 0, 1);

	// Create variables
	new string[128], Float:z;

	// Loop
	for (new i; i < sizeof(Obj_FloorDoors_B); i ++)
	{
	    // Create elevator floor door objects
	    Obj_FloorDoors_B[i][0] 	= CreateObject(18757, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B - 0.245, GetDoorsZCoordForFloor_B(i) + 0.05, 0.000000, 0.000000, 80.000000);
		Obj_FloorDoors_B[i][1] 	= CreateObject(18756, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B - 0.245, GetDoorsZCoordForFloor_B(i) + 0.05, 0.000000, 0.000000, 80.000000);

        // Format string for the floor 3D text label
		format(string, sizeof(string), "{CCCCCC}[%s]\n{CCCCCC}Aperte '{FFFFFF}ENTER{CCCCCC}' para chamar", FloorNames_B[i]);

		// Get label Z position
		z = GetDoorsZCoordForFloor_B(i);

		// Create floor label
		Label_Floors_B[i] = Create3DTextLabel(string, 0xCCCCCCAA, X_ELEVATOR_POS_B + 2, Y_ELEVATOR_POS_B -3, z - 0.2, 10.5, 0, 1);
	}

	// Open the car park floor doors and the elevator doors
	Floor_OpenDoors_B(0);
	Elevator_OpenDoors_B();

	// Exit here
	return 1;
}

stock Elevator_Destroy_B()
{
	// Destroys the elevator.

	DestroyObject(Obj_Elevator_B);
	DestroyObject(Obj_Elevator_BDoors_B[0]);
	DestroyObject(Obj_Elevator_BDoors_B[1]);
	Delete3DTextLabel(Label_Elevator_B);

	for(new i; i < sizeof(Obj_FloorDoors_B); i ++)
	{
	    DestroyObject(Obj_FloorDoors_B[i][0]);
		DestroyObject(Obj_FloorDoors_B[i][1]);
		Delete3DTextLabel(Label_Floors_B[i]);
	}

	return 1;
}

stock Elevator_OpenDoors_B()
{
	// Opens the elevator's doors.

	new Float:x, Float:y, Float:z;

	GetObjectPos(Obj_Elevator_BDoors_B[0], x, y, z);
	MoveObject(Obj_Elevator_BDoors_B[0], X_DOOR_L_OPENED_B, Y_DOOR_L_OPENED_B, z, DOORS_SPEED_B);
	MoveObject(Obj_Elevator_BDoors_B[1], X_DOOR_R_OPENED_B, Y_DOOR_R_OPENED_B, z, DOORS_SPEED_B);

	return 1;
}

stock Elevator_CloseDoors_B()
{
    // Closes the elevator's doors.

    if(ElevatorState_B == ELEVATOR_STATE_MOVING_B)
	    return 0;

    new Float:x, Float:y, Float:z;

	GetObjectPos(Obj_Elevator_BDoors_B[0], x, y, z);
	MoveObject(Obj_Elevator_BDoors_B[0], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, z, DOORS_SPEED_B);
	MoveObject(Obj_Elevator_BDoors_B[1], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, z, DOORS_SPEED_B);

	return 1;
}

stock Floor_OpenDoors_B(floorid)
{
    // Opens the doors at the specified floor.

    MoveObject(Obj_FloorDoors_B[floorid][0], X_FDOOR_L_OPENED_B, Y_FDOOR_L_OPENED_B, GetDoorsZCoordForFloor_B(floorid) + 0.05, DOORS_SPEED_B);
	MoveObject(Obj_FloorDoors_B[floorid][1], X_FDOOR_R_OPENED_B, Y_FDOOR_R_OPENED_B, GetDoorsZCoordForFloor_B(floorid) + 0.05, DOORS_SPEED_B);

	PlaySoundForPlayersInRange(6401, 50.0, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid) + 5.0);

	return 1;
}

stock Floor_CloseDoors_B(floorid)
{
    // Closes the doors at the specified floor.

    MoveObject(Obj_FloorDoors_B[floorid][0], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B - 0.245, GetDoorsZCoordForFloor_B(floorid) + 0.05, DOORS_SPEED_B);
	MoveObject(Obj_FloorDoors_B[floorid][1], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B - 0.245, GetDoorsZCoordForFloor_B(floorid) + 0.05, DOORS_SPEED_B);

	PlaySoundForPlayersInRange(6401, 50.0, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid) + 5.0);

	return 1;
}

stock Elevator_MoveToFloor_B(floorid)
{
	// Moves the elevator to specified floor (doors are meant to be already closed).

	ElevatorState_B = ELEVATOR_STATE_MOVING_B;
	ElevatorFloor_B = floorid;

	// Move the elevator slowly, to give time to clients to sync the object surfing. Then, boost it up:
	MoveObject(Obj_Elevator_B, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetElevatorZCoordForFloor_B(floorid), 0.25);
    MoveObject(Obj_Elevator_BDoors_B[0], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid), 0.25);
    MoveObject(Obj_Elevator_BDoors_B[1], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid), 0.25);
    Delete3DTextLabel(Label_Elevator_B);

	ElevatorBoostTimer_B = SetTimerEx("Elevator_Boost_B", 2000, 0, "i", floorid);

	return 1;
}

public Elevator_Boost_B(floorid)
{
	// Increases the elevator's speed until it reaches 'floorid'
	StopObject(Obj_Elevator_B);
	StopObject(Obj_Elevator_BDoors_B[0]);
	StopObject(Obj_Elevator_BDoors_B[1]);

	MoveObject(Obj_Elevator_B, X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetElevatorZCoordForFloor_B(floorid), ELEVATOR_SPEED_B);
    MoveObject(Obj_Elevator_BDoors_B[0], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid), ELEVATOR_SPEED_B);
    MoveObject(Obj_Elevator_BDoors_B[1], X_ELEVATOR_POS_B, Y_ELEVATOR_POS_B, GetDoorsZCoordForFloor_B(floorid), ELEVATOR_SPEED_B);

	return 1;
}

public Elevator_TurnToIdle_B()
{
	ElevatorState_B = ELEVATOR_STATE_IDLE_B;
	ReadNextFloorInQueue_B();

	return 1;
}

stock RemoveFirstQueueFloor_B()
{
	// Removes the data in ElevatorQueue_B[0], and reorders the queue accordingly.

	for(new i; i < sizeof(ElevatorQueue_B) - 1; i ++)
	    ElevatorQueue_B[i] = ElevatorQueue_B[i + 1];

	ElevatorQueue_B[sizeof(ElevatorQueue_B) - 1] = INVALID_FLOOR_B;

	return 1;
}

stock AddFloorToQueue_B(floorid)
{
 	// Adds 'floorid' at the end of the queue.

	// Scan for the first empty space:
	new slot = -1;
	for(new i; i < sizeof(ElevatorQueue_B); i ++)
	{
	    if(ElevatorQueue_B[i] == INVALID_FLOOR_B)
	    {
	        slot = i;
	        break;
	    }
	}

	if(slot != -1)
	{
	    ElevatorQueue_B[slot] = floorid;

     	// If needed, move the elevator.
	    if(ElevatorState_B == ELEVATOR_STATE_IDLE_B)
	        ReadNextFloorInQueue_B();

	    return 1;
	}

	return 0;
}

stock ResetElevatorQueue_B()
{
	// Resets the queue.

	for(new i; i < sizeof(ElevatorQueue_B); i ++)
	{
	    ElevatorQueue_B[i] 	= INVALID_FLOOR_B;
	    FloorRequestedBy_B[i] = INVALID_PLAYER_ID;
	}

	return 1;
}

stock IsFloorInQueue_B(floorid)
{
	// Checks if the specified floor is currently part of the queue.

	for(new i; i < sizeof(ElevatorQueue_B); i ++)
	    if(ElevatorQueue_B[i] == floorid)
	        return 1;

	return 0;
}

stock ReadNextFloorInQueue_B()
{
	// Reads the next floor in the queue, closes doors, and goes to it.

	if(ElevatorState_B != ELEVATOR_STATE_IDLE_B || ElevatorQueue_B[0] == INVALID_FLOOR_B)
	    return 0;

	Elevator_CloseDoors_B();
	Floor_CloseDoors_B(ElevatorFloor_B);

	return 1;
}

stock DidPlayerRequestElevator_B(playerid)
{
	for(new i; i < sizeof(FloorRequestedBy_B); i ++)
	    if(FloorRequestedBy_B[i] == playerid)
	        return 1;

	return 0;
}

stock ShowElevatorDialog_B(playerid)
{
	new string[512];
	for(new i; i < sizeof(ElevatorQueue_B); i ++)
	{
	    if(FloorRequestedBy_B[i] != INVALID_PLAYER_ID)
	        strcat(string, "{FF0000}");

	    strcat(string, FloorNames_B[i]);
	    strcat(string, "\n");
	}

	ShowPlayerDialog(playerid, DIALOG_ID_B, DIALOG_STYLE_LIST, "Elevador...", string, "Selecionar", "Cancelar");

	return 1;
}

stock CallElevator_B(playerid, floorid)
{
	// Calls the elevator (also used with the elevator dialog).

	if(FloorRequestedBy_B[floorid] != INVALID_PLAYER_ID || IsFloorInQueue_B(floorid))
	    return 0;

	FloorRequestedBy_B[floorid] = playerid;
	AddFloorToQueue_B(floorid);

	return 1;
}

stock Float:GetElevatorZCoordForFloor_B(floorid)
{
	// Return Z height value
    return (GROUND_Z_COORD_B + FloorZOffsets_B[floorid]);
}

stock Float:GetDoorsZCoordForFloor_B(floorid)
{
    // Return Z height value
	return (GROUND_Z_COORD_B + FloorZOffsets_B[floorid]);
}

