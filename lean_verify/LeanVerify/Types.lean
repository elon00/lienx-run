-- Grounded in lienx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lienx_runUnitCostWei : Nat := 100000
def lienx_runMaxCap : Nat := 10000
def lienx_runDecimals : Nat := 18
inductive LienxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
