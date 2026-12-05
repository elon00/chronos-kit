import LeanVerify.Transitions
namespace LeanVerify
def chronos_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronos_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
