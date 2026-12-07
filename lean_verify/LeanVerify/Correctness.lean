import LeanVerify.Security
namespace LeanVerify
theorem telomere_state_expiry_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : telomere_state_expiryMint st amt val = some st') :
    st'.totalSupply <= telomere_state_expiryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold telomere_state_expiryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem telomere_state_expiry_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : telomere_state_expiryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold telomere_state_expiryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
