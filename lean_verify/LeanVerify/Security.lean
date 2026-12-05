import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_conway_state_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_conway_state_aiMint st amt val = none := by
  simp [algobharat_conway_state_aiMint, hLock]

theorem algobharat_conway_state_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_conway_state_aiUnitCostWei) : algobharat_conway_state_aiMint st amt val = none := by
  unfold algobharat_conway_state_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_conway_state_ai_zero_owner_rejected (st : ContractState) :
    algobharat_conway_state_aiAcceptOwner st 0 = none := by
  simp [algobharat_conway_state_aiAcceptOwner]
end LeanVerify
