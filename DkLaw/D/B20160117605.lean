import DkLaw.Basic

namespace DkLaw.D.B20160117605
open DkLaw

def law : Law :=
  ⟨"B20160117605", "/eli/lta/2016/1176", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser vedrørende låne- og garantiordninger på jordbrugs- og fiskeriområdet", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 0⟩, ⟨"§ 1, stk. 5", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160117605
