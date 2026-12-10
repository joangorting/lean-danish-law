import DkLaw.Basic

namespace DkLaw.D.B20260113405
open DkLaw

def law : Law :=
  ⟨"B20260113405", "/eli/lta/2026/1134", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser til skovrydningsforordningen (EUDR)", "EUDR-bekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "3", 2⟩, ⟨"§ 9, stk. 5", "9", 6⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 7", "9", 1⟩, ⟨"§ 9, stk. 7", "9", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260113405
