-- Grounded in algobharat-conway-state-ai (contracts/ABCONWAYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_conway_state_aiUnitCostWei : Nat := 100000
def algobharat_conway_state_aiMaxCap : Nat := 10000
def algobharat_conway_state_aiDecimals : Nat := 9
inductive AlgobharatConwayStateAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
