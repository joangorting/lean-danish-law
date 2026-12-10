import DkLaw.Basic

namespace DkLaw.D.B20260003405
open DkLaw

def law : Law :=
  ⟨"B20260003405", "/eli/lta/2026/34", "BEKH",
   "Bekendtgørelse om en a-kasses pligt til at vejlede m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "13", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 36, stk. 2", "36", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260003405
