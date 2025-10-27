#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputController.generated.h"

/**
 * A player controller class that handles player input in Unreal Engine
 */
UCLASS()
class APlayerInputController : public APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputController();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Input mapping functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);
	void Jump();
	void Fire();

	// Input components
	void SetupInputComponent() override;

private:
	// Variables to store input values
	float MoveForwardValue;
	float MoveRightValue;
};