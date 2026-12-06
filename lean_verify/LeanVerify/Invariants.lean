import LeanVerify.Transitions
namespace LeanVerify
def spatialx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spatialx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
