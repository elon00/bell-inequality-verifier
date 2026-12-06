-- Grounded in bell-inequality-verifier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bell_inequality_verifierUnitCostWei : Nat := 100000
def bell_inequality_verifierMaxCap : Nat := 10000
def bell_inequality_verifierDecimals : Nat := 18
inductive BellInequalityVerifierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
