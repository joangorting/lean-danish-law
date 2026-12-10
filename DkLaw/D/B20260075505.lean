import DkLaw.Basic

namespace DkLaw.D.B20260075505
open DkLaw

def law : Law :=
  ⟨"B20260075505", "/eli/lta/2026/755", "BEKH",
   "Bekendtgørelse om eksamener m.v. for godkendte revisorer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 8, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 5", "6", 6⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "16", 4⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "6", 3⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 1", "11", 4⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 1", "11", 2⟩, ⟨"§ 15, stk. 1", "11", 3⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 5", "7", 3⟩, ⟨"§ 16, stk. 5", "11", 5⟩, ⟨"§ 16, stk. 5", "18", 0⟩, ⟨"§ 16, stk. 5", "19", 0⟩, ⟨"§ 16, stk. 6", "20", 0⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 2⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 3", "1", 0⟩, ⟨"§ 17, stk. 7", "2", 4⟩, ⟨"§ 17, stk. 8", "1", 0⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 2", "1", 0⟩, ⟨"§ 20, stk. 3", "1", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 23", "7", 1⟩, ⟨"§ 23", "25", 0⟩, ⟨"§ 23", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 23", "§ 25", "missing_para"⟩, ⟨"§ 23", "§ 26", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260075505
