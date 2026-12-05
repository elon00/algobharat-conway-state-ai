import LeanVerify.Transitions
namespace LeanVerify
def algobharat_conway_state_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_conway_state_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
