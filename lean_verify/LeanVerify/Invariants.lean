import LeanVerify.Transitions
namespace LeanVerify
def lienx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lienx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
