import LeanVerify.Transitions
namespace LeanVerify
def telomere_state_expirySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telomere_state_expiryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
