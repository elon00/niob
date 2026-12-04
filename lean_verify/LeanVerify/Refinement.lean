import LeanVerify.Correctness
namespace LeanVerify
def niobInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (niobMint niobInit 2 (2 * niobUnitCostWei)).isSome = true := by decide
example : niobMint { niobInit with locked := 2 } 1 niobUnitCostWei = none := by decide
example : niobAcceptOwner niobInit 0 = none := by decide
end LeanVerify
