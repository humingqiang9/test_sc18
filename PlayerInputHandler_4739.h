// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "PlayerInputHandler_4739.generated.h"

UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class UPlayerInputHandler_4739 : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputHandler_4739();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Function to set up player input component
	void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent);

	// Movement functions
	void MoveForward(float Value);
	void MoveRight(float Value);

	// Jump functions
	void Jump();
	void StopJumping();

	// Action functions
	void PrimaryAction();
	void SecondaryAction();
};