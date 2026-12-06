-- Grounded in mirage-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mirage_lensUnitCostWei : Nat := 100000
def mirage_lensMaxCap : Nat := 10000
def mirage_lensDecimals : Nat := 18
inductive MirageLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
