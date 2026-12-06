import LeanVerify.Invariants
namespace LeanVerify
theorem bell_inequality_verifier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bell_inequality_verifierMint st amt val = none := by
  simp [bell_inequality_verifierMint, hLock]

theorem bell_inequality_verifier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bell_inequality_verifierUnitCostWei) : bell_inequality_verifierMint st amt val = none := by
  unfold bell_inequality_verifierMint
  simp [Nat.not_le_of_lt hUnder]

theorem bell_inequality_verifier_zero_owner_rejected (st : ContractState) :
    bell_inequality_verifierAcceptOwner st 0 = none := by
  simp [bell_inequality_verifierAcceptOwner]
end LeanVerify
