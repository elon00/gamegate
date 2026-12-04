import LeanVerify.Correctness
namespace LeanVerify
def gamegateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gamegateMint gamegateInit 2 (2 * gamegateUnitCostWei)).isSome = true := by decide
example : gamegateMint { gamegateInit with locked := 2 } 1 gamegateUnitCostWei = none := by decide
example : gamegateAcceptOwner gamegateInit 0 = none := by decide
end LeanVerify
