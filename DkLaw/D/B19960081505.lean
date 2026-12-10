import DkLaw.Basic

namespace DkLaw.D.B19960081505
open DkLaw

def law : Law :=
  ⟨"B19960081505", "/eli/lta/1996/815", "BEKH",
   "Bekendtgørelse om omdannelse af almennyttige boligselskaber m.v. til almene boligorganisationer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 2", "3", 3⟩, ⟨"§ 10, stk. 2", "3", 4⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "16", 2⟩, ⟨"§ 13", "16", 3⟩, ⟨"§ 13", "20", 0⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "21", 0⟩, ⟨"§ 19", "21", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 21", "18", 0⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 2", "16", 2⟩, ⟨"§ 22, stk. 2", "16", 3⟩, ⟨"§ 23", "22", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960081505
