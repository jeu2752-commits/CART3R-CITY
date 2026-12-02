#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "CART3RPlayerCharacter.generated.h"
class USpringArmComponent;
class UCameraComponent;
UCLASS()
class CART3R_CITY_API ACART3RPlayerCharacter : public ACharacter {
 GENERATED_BODY()
public:
 ACART3RPlayerCharacter();
protected:
 virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override;
 void MoveForward(float Value); void MoveRight(float Value); void Turn(float Value); void LookUp(float Value);
private:
 UPROPERTY(VisibleAnywhere, Category="Camera") TObjectPtr<USpringArmComponent> CameraBoom;
 UPROPERTY(VisibleAnywhere, Category="Camera") TObjectPtr<UCameraComponent> FollowCamera;
};
