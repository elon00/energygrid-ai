import LeanVerify.Correctness
namespace LeanVerify
def energygrid_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (energygrid_aiExecute energygrid_aiInitNode 101 5 true).isSome = true := by decide
example : energygrid_aiExecute energygrid_aiInitNode 101 5 false = none := by decide
example : energygrid_aiExecute { energygrid_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
