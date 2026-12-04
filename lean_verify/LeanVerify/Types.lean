-- Grounded in proofx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def proofxUnitCostWei : Nat := 1
def proofxMaxCap : Nat := 10000
def proofxDecimals : Nat := 9
inductive ProofxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
