import DkLaw.Basic

namespace DkLaw.D.B20250048805
open DkLaw

def law : Law :=
  ⟨"B20250048805", "/eli/lta/2025/488", "BEKH",
   "Bekendtgørelse om private forhyrings- og formidlingstjenester for fiskeres virksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 3, stk. 3", "9", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "4", 0⟩, ⟨"§ 3, stk. 4", "5", 0⟩, ⟨"§ 3, stk. 4", "8", 0⟩, ⟨"§ 3, stk. 4", "9", 0⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250048805
