import DkLaw.Basic

namespace DkLaw.D.A20260086729
open DkLaw

def law : Law :=
  ⟨"A20260086729", "/eli/lta/2026/867", "LBKH",
   "Bekendtgørelse af lov om indsamling m.v.", "Indsamlingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "13 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 5, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf) "3 a" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "11", 3⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "4", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3 a, stk. 1", "3", 2⟩, ⟨"§ 3 a, stk. 2", "4", 7⟩, ⟨"§ 3 a, stk. 2", "11", 4⟩, ⟨"§ 4, stk. 3", "10", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 3⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 1", "5", 3⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 6", "8", 0⟩, ⟨"§ 11, stk. 3", "10", 6⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "5", 3⟩, ⟨"§ 14, stk. 1", "6", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "2", 2⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "3", 4⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 2", "11", 3⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 2", "8", 0⟩, ⟨"§ 17, stk. 2", "10", 0⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 4", "5", 2⟩, ⟨"§ 17, stk. 5", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260086729
