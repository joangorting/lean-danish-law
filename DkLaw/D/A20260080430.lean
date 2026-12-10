import DkLaw.Basic

namespace DkLaw.D.A20260080430
open DkLaw

def law : Law :=
  ⟨"A20260080430", "/eli/lta/2026/804", "LOVH",
   "Lov om id-kort på byggepladser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "72", 0⟩, ⟨"§ 10, stk. 2", "79", 0⟩, ⟨"§ 10, stk. 2", "80", 0⟩, ⟨"§ 10, stk. 2", "81 c", 0⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 3", "6", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 3", "12", 0⟩, ⟨"§ 14, stk. 3", "4", 5⟩, ⟨"§ 14, stk. 3", "6", 3⟩, ⟨"§ 15, stk. 1", "3", 4⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "6", 2⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "7", 2⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 4", "7", 1⟩, ⟨"§ 15, stk. 4", "7", 2⟩, ⟨"§ 15, stk. 4", "11", 1⟩, ⟨"§ 15, stk. 4", "12", 0⟩, ⟨"§ 15, stk. 5", "3", 4⟩, ⟨"§ 15, stk. 5", "4", 1⟩, ⟨"§ 15, stk. 5", "6", 2⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 3", "17", 0⟩, ⟨"§ 16, stk. 4", "17", 0⟩, ⟨"§ 16, stk. 5", "17", 0⟩, ⟨"§ 20", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 72", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 79", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 80", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 81 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260080430
