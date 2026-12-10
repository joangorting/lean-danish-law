import DkLaw.Basic

namespace DkLaw.D.A20250030829
open DkLaw

def law : Law :=
  ⟨"A20250030829", "/eli/lta/2025/308", "LBKH",
   "Bekendtgørelse af lov om afgift af polyvinylklorid og ftalater (pvc-afgiftsloven)", "Pvc-afgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "6", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "13", 2⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 3", "3", 3⟩, ⟨"§ 10, stk. 3", "13", 3⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 5", "10", 2⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 7", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 17", "15", 1⟩, ⟨"§ 17", "15", 6⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 18", "3", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 22, stk. 1", "3", 1⟩, ⟨"§ 22, stk. 1", "10", 1⟩, ⟨"§ 22, stk. 1", "10", 2⟩, ⟨"§ 22, stk. 1", "10", 3⟩, ⟨"§ 22, stk. 1", "13", 1⟩, ⟨"§ 22, stk. 1", "15", 2⟩, ⟨"§ 22, stk. 1", "15", 3⟩, ⟨"§ 22, stk. 1", "15", 4⟩, ⟨"§ 22, stk. 1", "15", 5⟩, ⟨"§ 22, stk. 1", "16", 3⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "13", 4⟩, ⟨"§ 24, stk. 5", "24", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250030829
