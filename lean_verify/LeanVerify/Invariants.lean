import LeanVerify.Transitions
namespace LeanVerify
def voxelx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voxelx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
