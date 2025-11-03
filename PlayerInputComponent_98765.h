#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "PlayerInputComponent_98765.generated.h"

UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class UPlayerInputComponent_98765 : public UActorComponent
{
	GENERATED_BODY()

public:	
	// Sets default values for this component's properties
	UPlayerInputComponent_98765();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Function to handle player movement input
	UFUNCTION(BlueprintCallable, Category = "Player Input")
	void HandleMoveForward(float Value);

	UFUNCTION(BlueprintCallable, Category = "Player Input")
	void HandleMoveRight(float Value);

	// Function to handle player actions
	UFUNCTION(BlueprintCallable, Category = "Player Input")
	void HandleJump();

	UFUNCTION(BlueprintCallable, Category = "Player Input")
	void HandleFire();

	// Function to bind input to functions
	UFUNCTION(BlueprintCallable, Category = "Player Input")
	void SetupPlayerInput(UInputComponent* PlayerInputComponent);

private:
	// Store movement values
	float MoveForwardValue;
	float MoveRightValue;
};