import DkLaw.Basic

namespace DkLaw.D.A20260033829
open DkLaw

def law : Law :=
  ⟨"A20260033829", "/eli/lta/2026/338", "LBKH",
   "Bekendtgørelse af lov om trossamfund uden for folkekirken (trossamfundsloven)", "Trossamfundsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 6, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 7, []⟩ .leaf) "25" ⟨"repealed", 0, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "7", 4⟩, ⟨"§ 10, stk. 1", "22", 0⟩, ⟨"§ 10, stk. 2", "22", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "16", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 1", "7", 2⟩, ⟨"§ 20, stk. 2", "8", 0⟩, ⟨"§ 20, stk. 2", "8", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "8", 0⟩, ⟨"§ 24, stk. 2", "23", 0⟩, ⟨"§ 24, stk. 2", "27", 0⟩, ⟨"§ 24, stk. 3", "7", 1⟩, ⟨"§ 24, stk. 6", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260033829
