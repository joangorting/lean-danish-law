import DkLaw.Basic

namespace DkLaw.D.B20250099805
open DkLaw

def law : Law :=
  ⟨"B20250099805", "/eli/lta/2025/998", "BEKH",
   "Bekendtgørelse om kommunernes budget- og regnskabsvæsen, revision m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 4", "7", 2⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 10", "8", 4⟩, ⟨"§ 11", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250099805
