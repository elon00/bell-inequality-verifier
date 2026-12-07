import LeanVerify.Correctness
namespace LeanVerify
def bell_inequality_verifierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bell_inequality_verifierMint bell_inequality_verifierInit 2 (2 * bell_inequality_verifierUnitCostWei)).isSome = true := by decide
example : bell_inequality_verifierMint { bell_inequality_verifierInit with locked := 2 } 1 bell_inequality_verifierUnitCostWei = none := by decide
example : bell_inequality_verifierAcceptOwner bell_inequality_verifierInit 0 = none := by decide
end LeanVerify
