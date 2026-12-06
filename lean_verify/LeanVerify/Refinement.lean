import LeanVerify.Correctness
namespace LeanVerify
def vagus_nerve_pacemakerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vagus_nerve_pacemakerMint vagus_nerve_pacemakerInit 2 (2 * vagus_nerve_pacemakerUnitCostWei)).isSome = true := by decide
example : vagus_nerve_pacemakerMint { vagus_nerve_pacemakerInit with locked := 2 } 1 vagus_nerve_pacemakerUnitCostWei = none := by decide
example : vagus_nerve_pacemakerAcceptOwner vagus_nerve_pacemakerInit 0 = none := by decide
end LeanVerify
