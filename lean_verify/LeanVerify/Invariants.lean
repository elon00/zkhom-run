import LeanVerify.Transitions
namespace LeanVerify
def zkhom_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkhom_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
