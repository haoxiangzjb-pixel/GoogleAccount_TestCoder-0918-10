#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * APlayerInputHandler - Handles player input for Unreal Engine projects
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    APlayerInputHandler();

    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

    // Movement functions
    void MoveForward(float Value);
    void MoveRight(float Value);

    // Look functions
    void TurnAtRate(float Rate);
    void LookUpAtRate(float Rate);

    // Action functions
    void Jump();
    void Shoot();

private:
    // Input mapping context reference
    class UInputMappingContext* InputMappingContext;

    // Input action references
    class UInputAction* MoveForwardAction;
    class UInputAction* MoveRightAction;
    class UInputAction* JumpAction;
    class UInputAction* ShootAction;
};