import DkLaw.Basic

namespace DkLaw.D.B20250150905
open DkLaw

def law : Law :=
  ⟨"B20250150905", "/eli/lta/2025/1509", "BEKH",
   "Bekendtgørelse om budget- og regnskabsvæsen, revision m.v. for regionerne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 1, stk. 1", "3", 3⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 4", "7", 2⟩, ⟨"§ 9", "3", 6⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250150905
