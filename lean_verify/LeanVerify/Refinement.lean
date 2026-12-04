import LeanVerify.Correctness
namespace LeanVerify
def bytexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bytexMint bytexInit 2 (2 * bytexUnitCostWei)).isSome = true := by decide
example : bytexMint { bytexInit with locked := 2 } 1 bytexUnitCostWei = none := by decide
example : bytexAcceptOwner bytexInit 0 = none := by decide
end LeanVerify
