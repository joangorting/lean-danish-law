import DkLaw.Basic

namespace DkLaw.D.B20260094405
open DkLaw

def law : Law :=
  ⟨"B20260094405", "/eli/lta/2026/944", "BEKH",
   "Bekendtgørelse for Grønland om fødevarevirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 8, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 9, stk. 2", "7", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "19", 0⟩, ⟨"§ 11, stk. 1", "9", 4⟩, ⟨"§ 12, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 2", "11", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 3", "4", 0⟩, ⟨"§ 21, stk. 3", "5", 0⟩, ⟨"§ 21, stk. 3", "7", 0⟩, ⟨"§ 21, stk. 3", "8", 0⟩, ⟨"§ 21, stk. 3", "19", 0⟩, ⟨"§ 25, stk. 1", "10", 2⟩, ⟨"§ 25, stk. 2", "9", 0⟩, ⟨"§ 26, stk. 1", "4", 0⟩, ⟨"§ 26, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "7", 1⟩, ⟨"§ 26, stk. 1", "7", 2⟩, ⟨"§ 26, stk. 1", "7", 3⟩, ⟨"§ 26, stk. 1", "9", 0⟩, ⟨"§ 26, stk. 1", "10", 1⟩, ⟨"§ 26, stk. 1", "10", 4⟩, ⟨"§ 26, stk. 1", "11", 1⟩, ⟨"§ 26, stk. 1", "11", 2⟩, ⟨"§ 26, stk. 1", "12", 0⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 1", "18", 1⟩, ⟨"§ 26, stk. 1", "19", 1⟩, ⟨"§ 26, stk. 1", "19", 5⟩, ⟨"§ 26, stk. 1", "20", 0⟩, ⟨"§ 26, stk. 1", "21", 2⟩, ⟨"§ 26, stk. 1", "22", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 26, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260094405
