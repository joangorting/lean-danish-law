import DkLaw.Basic

namespace DkLaw.D.B20250084605
open DkLaw

def law : Law :=
  ⟨"B20250084605", "/eli/lta/2025/846", "BEKH",
   "Bekendtgørelse om særlig råden over vejareal", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250084605
