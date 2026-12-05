import LeanVerify.Correctness
namespace LeanVerify
def alexander_fleming_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alexander_fleming_aiMint alexander_fleming_aiInit 2 (2 * alexander_fleming_aiUnitCostWei)).isSome = true := by decide
example : alexander_fleming_aiMint { alexander_fleming_aiInit with locked := 2 } 1 alexander_fleming_aiUnitCostWei = none := by decide
example : alexander_fleming_aiAcceptOwner alexander_fleming_aiInit 0 = none := by decide
end LeanVerify
