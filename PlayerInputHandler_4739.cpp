// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler_4739.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"

// Sets default values for this component's properties
UPlayerInputHandler_4739::UPlayerInputHandler_4739()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.
	PrimaryComponentTick.bCanEverTick = true;
}


// Called when the game starts
void UPlayerInputHandler_4739::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UPlayerInputHandler_4739::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UPlayerInputHandler_4739::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	if (!PlayerInputComponent) return;

	// Bind action events
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &UPlayerInputHandler_4739::Jump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &UPlayerInputHandler_4739::StopJumping);

	// Bind axis events
	PlayerInputComponent->BindAxis("MoveForward", this, &UPlayerInputHandler_4739::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &UPlayerInputHandler_4739::MoveRight);

	// Bind additional actions
	PlayerInputComponent->BindAction("PrimaryAction", IE_Pressed, this, &UPlayerInputHandler_4739::PrimaryAction);
	PlayerInputComponent->BindAction("SecondaryAction", IE_Pressed, this, &UPlayerInputHandler_4739::SecondaryAction);
}

void UPlayerInputHandler_4739::MoveForward(float Value)
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		if (APawn* ControlledPawn = PC->GetPawn())
		{
			// Find the forward direction
			FVector Direction = ControlledPawn->GetActorForwardVector();
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

void UPlayerInputHandler_4739::MoveRight(float Value)
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		if (APawn* ControlledPawn = PC->GetPawn())
		{
			// Find the right direction
			FVector Direction = ControlledPawn->GetActorRightVector();
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

void UPlayerInputHandler_4739::Jump()
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		if (APawn* ControlledPawn = PC->GetPawn())
		{
			ACharacter* Character = Cast<ACharacter>(ControlledPawn);
			if (Character)
			{
				Character->Jump();
			}
		}
	}
}

void UPlayerInputHandler_4739::StopJumping()
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		if (APawn* ControlledPawn = PC->GetPawn())
		{
			ACharacter* Character = Cast<ACharacter>(ControlledPawn);
			if (Character)
			{
				Character->StopJumping();
			}
		}
	}
}

void UPlayerInputHandler_4739::PrimaryAction()
{
	// Handle primary action (e.g., shoot, interact, etc.)
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Green, TEXT("Primary Action Triggered"));
	}
}

void UPlayerInputHandler_4739::SecondaryAction()
{
	// Handle secondary action (e.g., aim, special ability, etc.)
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Blue, TEXT("Secondary Action Triggered"));
	}
}