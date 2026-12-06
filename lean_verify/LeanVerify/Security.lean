import LeanVerify.Invariants
namespace LeanVerify
theorem telomere_state_expiry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telomere_state_expiryMint st amt val = none := by
  simp [telomere_state_expiryMint, hLock]

theorem telomere_state_expiry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telomere_state_expiryUnitCostWei) : telomere_state_expiryMint st amt val = none := by
  unfold telomere_state_expiryMint
  simp [Nat.not_le_of_lt hUnder]

theorem telomere_state_expiry_zero_owner_rejected (st : ContractState) :
    telomere_state_expiryAcceptOwner st 0 = none := by
  simp [telomere_state_expiryAcceptOwner]
end LeanVerify
