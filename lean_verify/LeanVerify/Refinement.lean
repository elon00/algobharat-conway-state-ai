import LeanVerify.Correctness
namespace LeanVerify
def algobharat_conway_state_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_conway_state_aiMint algobharat_conway_state_aiInit 2 (2 * algobharat_conway_state_aiUnitCostWei)).isSome = true := by decide
example : algobharat_conway_state_aiMint { algobharat_conway_state_aiInit with locked := 2 } 1 algobharat_conway_state_aiUnitCostWei = none := by decide
example : algobharat_conway_state_aiAcceptOwner algobharat_conway_state_aiInit 0 = none := by decide
end LeanVerify
