import DkLaw.Basic

namespace DkLaw.D.A20260090229
open DkLaw

def law : Law :=
  ⟨"A20260090229", "/eli/lta/2026/902", "LBKH",
   "Bekendtgørelse af lov om ioniserende stråling og strålebeskyttelse (strålebeskyttelsesloven)", "Strålebeskyttelsesloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "13 a" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "15 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "17 a" ⟨"active", 1, []⟩ .leaf)) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf) "23 a" ⟨"active", 4, []⟩ (.node .leaf "23 b" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 4, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 18, stk. 2", "2", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21", "2", 0⟩, ⟨"§ 23 a, stk. 4", "23 a", 3⟩, ⟨"§ 23 b, stk. 2", "23 b", 1⟩, ⟨"§ 23 b, stk. 3", "23 b", 1⟩, ⟨"§ 23 b, stk. 4", "23 b", 3⟩, ⟨"§ 26, stk. 1", "14", 1⟩, ⟨"§ 26, stk. 1", "14", 2⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260090229
