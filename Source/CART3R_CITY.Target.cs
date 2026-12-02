using UnrealBuildTool;
public class CART3R_CITYTarget : TargetRules {
 public CART3R_CITYTarget(TargetInfo Target) : base(Target) {
  Type = TargetType.Game; DefaultBuildSettings = BuildSettingsVersion.V5;
  IncludeOrderVersion = EngineIncludeOrderVersion.Unreal5_4;
  ExtraModuleNames.Add("CART3R_CITY");
 }
}