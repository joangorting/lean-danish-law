import DkLaw.Basic

namespace DkLaw.D.B20250170605
open DkLaw

def law : Law :=
  ⟨"B20250170605", "/eli/lta/2025/1706", "BEKH",
   "Bekendtgørelse om regulering af væsentlige økonomiske dispositioner i Region Sjælland og Region Hovedstaden i 2025 og 2026", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 5", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250170605
