import DkLaw.Basic

namespace DkLaw.D.B20170100605
open DkLaw

def law : Law :=
  ⟨"B20170100605", "/eli/lta/2017/1006", "BEKH",
   "Bekendtgørelse om Miljø- og Fødevareklagenævnets behandling af klager over Fødevarestyrelsens og visse af Grønlands Selvstyres afgørelser vedrørende Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170100605
