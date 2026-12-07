import LeanVerify.Correctness
namespace LeanVerify
def telomere_state_expiryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telomere_state_expiryMint telomere_state_expiryInit 2 (2 * telomere_state_expiryUnitCostWei)).isSome = true := by decide
example : telomere_state_expiryMint { telomere_state_expiryInit with locked := 2 } 1 telomere_state_expiryUnitCostWei = none := by decide
example : telomere_state_expiryAcceptOwner telomere_state_expiryInit 0 = none := by decide
end LeanVerify
