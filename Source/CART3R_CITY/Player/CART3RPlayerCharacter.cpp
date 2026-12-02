#include "Player/CART3RPlayerCharacter.h"
#include "Camera/CameraComponent.h"
#include "GameFramework/SpringArmComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
ACART3RPlayerCharacter::ACART3RPlayerCharacter() {
 CameraBoom=CreateDefaultSubobject<USpringArmComponent>(TEXT("CameraBoom"));
 CameraBoom->SetupAttachment(RootComponent); CameraBoom->TargetArmLength=350.f; CameraBoom->bUsePawnControlRotation=true;
 FollowCamera=CreateDefaultSubobject<UCameraComponent>(TEXT("FollowCamera"));
 FollowCamera->SetupAttachment(CameraBoom,USpringArmComponent::SocketName);
 bUseControllerRotationYaw=false; GetCharacterMovement()->bOrientRotationToMovement=true;
}
void ACART3RPlayerCharacter::SetupPlayerInputComponent(UInputComponent* P) {
 Super::SetupPlayerInputComponent(P);
 P->BindAxis("MoveForward",this,&ACART3RPlayerCharacter::MoveForward);
 P->BindAxis("MoveRight",this,&ACART3RPlayerCharacter::MoveRight);
 P->BindAxis("Turn",this,&ACART3RPlayerCharacter::Turn);
 P->BindAxis("LookUp",this,&ACART3RPlayerCharacter::LookUp);
}
void ACART3RPlayerCharacter::MoveForward(float V) {
 if(Controller && FMath::Abs(V)>KINDA_SMALL_NUMBER) AddMovementInput(FRotationMatrix(Controller->GetControlRotation()).GetUnitAxis(EAxis::X),V);
}
void ACART3RPlayerCharacter::MoveRight(float V) {
 if(Controller && FMath::Abs(V)>KINDA_SMALL_NUMBER) AddMovementInput(FRotationMatrix(Controller->GetControlRotation()).GetUnitAxis(EAxis::Y),V);
}
void ACART3RPlayerCharacter::Turn(float V){AddControllerYawInput(V);}
void ACART3RPlayerCharacter::LookUp(float V){AddControllerPitchInput(V);}
