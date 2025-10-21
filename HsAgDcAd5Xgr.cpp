#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();

    // Get the Enhanced Input Subsystem
    if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
    {
        // Add the input mapping context
        Subsystem->AddMappingContext(InputMappingContext, 0);
    }
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Set up action bindings
    if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
    {
        // Binding the movement actions
        EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
        EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);

        // Binding the look actions
        EnhancedInputComponent->BindAction("Turn", ETriggerEvent::Triggered, this, &APlayerInputHandler::TurnAtRate);
        EnhancedInputComponent->BindAction("LookUp", ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUpAtRate);

        // Binding the action actions
        EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Jump);
        EnhancedInputComponent->BindAction(ShootAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Shoot);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the forward direction
        AddMovementInput(GetActorForwardVector(), Value);
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the right direction
        AddMovementInput(GetActorRightVector(), Value);
    }
}

void APlayerInputHandler::TurnAtRate(float Rate)
{
    // Calculate the turn rate (multiplied by sensitivity and frame time)
    AddControllerYawInput(Rate * 50.0f * GetWorld()->GetDeltaSeconds());
}

void APlayerInputHandler::LookUpAtRate(float Rate)
{
    // Calculate the look up rate (multiplied by sensitivity and frame time)
    AddControllerPitchInput(Rate * 50.0f * GetWorld()->GetDeltaSeconds());
}

void APlayerInputHandler::Jump()
{
    // Handle jump action
    APlayerController::Jump();
}

void APlayerInputHandler::Shoot()
{
    // Handle shoot action
    // This would typically spawn a projectile or trigger a weapon system
}