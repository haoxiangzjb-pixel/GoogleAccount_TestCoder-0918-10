#include "PlayerInputComponent_98765.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/InputComponent.h"

// Sets default values for this component's properties
UPlayerInputComponent_98765::UPlayerInputComponent_98765()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.
	PrimaryComponentTick.bCanEverTick = true;
}


// Called when the game starts
void UPlayerInputComponent_98765::BeginPlay()
{
	Super::BeginPlay();
	
	// Initialize movement values
	MoveForwardValue = 0.0f;
	MoveRightValue = 0.0f;
}


// Called every frame
void UPlayerInputComponent_98765::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// Get the owning character
	ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
	if (OwnerCharacter && OwnerCharacter->GetMovementComponent())
	{
		// Apply movement based on input values
		if (!FMath::IsNearlyZero(MoveForwardValue))
		{
			OwnerCharacter->AddMovementInput(OwnerCharacter->GetActorForwardVector(), MoveForwardValue);
		}

		if (!FMath::IsNearlyZero(MoveRightValue))
		{
			OwnerCharacter->AddMovementInput(OwnerCharacter->GetActorRightVector(), MoveRightValue);
		}
	}
}


void UPlayerInputComponent_98765::HandleMoveForward(float Value)
{
	MoveForwardValue = Value;
}

void UPlayerInputComponent_98765::HandleMoveRight(float Value)
{
	MoveRightValue = Value;
}

void UPlayerInputComponent_98765::HandleJump()
{
	ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
	if (OwnerCharacter)
	{
		OwnerCharacter->Jump();
	}
}

void UPlayerInputComponent_98765::HandleFire()
{
	// Add firing logic here
	// This could trigger a weapon component or other firing mechanism
	UE_LOG(LogTemp, Warning, TEXT("Fire input received"));
}

void UPlayerInputComponent_98765::SetupPlayerInput(UInputComponent* PlayerInputComponent)
{
	if (PlayerInputComponent)
	{
		// Bind axis mappings
		PlayerInputComponent->BindAxis("MoveForward", this, &UPlayerInputComponent_98765::HandleMoveForward);
		PlayerInputComponent->BindAxis("MoveRight", this, &UPlayerInputComponent_98765::HandleMoveRight);

		// Bind action mappings
		PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &UPlayerInputComponent_98765::HandleJump);
		PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &UPlayerInputComponent_98765::HandleFire);
	}
}