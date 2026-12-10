import DkLaw.Basic

namespace DkLaw.D.B20260087405
open DkLaw

def law : Law :=
  ⟨"B20260087405", "/eli/lta/2026/874", "BEKH",
   "Bekendtgørelse om tilskud, regnskab og revision m.v. ved universiteterne", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 6, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 7, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)) "29" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 8, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 4, stk. 1", "17", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "8", 1⟩, ⟨"§ 4, stk. 1", "8", 2⟩, ⟨"§ 4, stk. 1", "6", 8⟩, ⟨"§ 4, stk. 2", "20", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "20", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 5", "4", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 6", "3", 0⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 7", "4", 0⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 6, stk. 8", "3", 0⟩, ⟨"§ 6, stk. 8", "4", 1⟩, ⟨"§ 6, stk. 8", "20", 0⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 4", "17", 0⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 17, stk. 1", "16", 2⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 20, stk. 1", "3", 1⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "26", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 4", "25", 2⟩, ⟨"§ 25, stk. 5", "25", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "27", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 8, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260087405
