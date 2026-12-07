-- Grounded in vagus-nerve-pacemaker (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vagus_nerve_pacemakerUnitCostWei : Nat := 100000
def vagus_nerve_pacemakerMaxCap : Nat := 10000
def vagus_nerve_pacemakerDecimals : Nat := 18
inductive VagusNervePacemakerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
