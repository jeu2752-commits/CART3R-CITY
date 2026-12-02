using UnrealBuildTool;
public class CART3R_CITYEditorTarget : TargetRules {
 public CART3R_CITYEditorTarget(TargetInfo Target) : base(Target) {
  Type = TargetType.Editor; DefaultBuildSettings = BuildSettingsVersion.V5;
  IncludeOrderVersion = EngineIncludeOrderVersion.Unreal5_4;
  ExtraModuleNames.Add("CART3R_CITY");
 }
}