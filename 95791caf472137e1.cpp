#include "PlayerInputController.h"
#include "Engine/Engine.h"

APlayerInputController::APlayerInputController()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputController::BeginPlay()
{
	Super::BeginPlay();
	
	// Additional initialization code
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Green, TEXT("Player Input Controller Initialized!"));
	}
}

void APlayerInputController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input functions to input events
	if (InputComponent)
	{
		// Axis mappings
		InputComponent->BindAxis("MoveForward", this, &APlayerInputController::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputController::MoveRight);
		InputComponent->BindAxis("LookUp", this, &APlayerInputController::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputController::Turn);

		// Action mappings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputController::Jump);
		InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputController::Fire);
	}
}

void APlayerInputController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
		MoveForwardValue = Value;
	}
}

void APlayerInputController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
		MoveRightValue = Value;
	}
}

void APlayerInputController::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down input
		AddControllerPitchInput(Value);
	}
}

void APlayerInputController::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn left/right input
		AddControllerYawInput(Value);
	}
}

void APlayerInputController::Jump()
{
	// Handle jump input
	// This would typically trigger the character's jump function
	if (CanJump())
	{
		// Jump implementation would go here
	}
}

void APlayerInputController::Fire()
{
	// Handle fire input
	// This would typically trigger the character's fire function
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Firing!"));
	}
}