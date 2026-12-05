-- Grounded in fhegate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhegate_gateUnitCostWei : Nat := 100000
def fhegate_gateMaxCap : Nat := 10000
def fhegate_gateDecimals : Nat := 18
inductive FhegateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
