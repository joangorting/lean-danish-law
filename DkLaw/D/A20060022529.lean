import DkLaw.Basic

namespace DkLaw.D.A20060022529
open DkLaw

def law : Law :=
  ⟨"A20060022529", "/eli/lta/2006/225", "LBKH",
   "Bekendtgørelse af værnepligtsloven", "Værnepligtsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "21 a" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "24 a" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)))) "29" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 3, []⟩ .leaf) "30 a" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 4, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf))) "4" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf) "4 b" ⟨"active", 3, []⟩ .leaf) "42" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "78" ⟨"active", 1, []⟩ .leaf) "79" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "13", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 4 a", "4", 1⟩, ⟨"§ 4 b, stk. 1", "4", 0⟩, ⟨"§ 4 b, stk. 1", "4 a", 0⟩, ⟨"§ 4 b, stk. 2", "4", 1⟩, ⟨"§ 4 b, stk. 3", "4", 0⟩, ⟨"§ 4 b, stk. 3", "4 a", 0⟩, ⟨"§ 6", "13", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 10, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "27", 0⟩, ⟨"§ 11, stk. 1", "28", 0⟩, ⟨"§ 11, stk. 1", "29", 0⟩, ⟨"§ 13, stk. 4", "27", 0⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "13", 1⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 21", "18", 1⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 24 a, stk. 3", "4 b", 2⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 30, stk. 1", "27", 0⟩, ⟨"§ 30, stk. 1", "28", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "29", 0⟩, ⟨"§ 30 a", "27", 0⟩, ⟨"§ 32", "13", 0⟩, ⟨"§ 34", "13", 1⟩, ⟨"§ 34", "14", 1⟩, ⟨"§ 34", "13", 2⟩, ⟨"§ 34", "15", 1⟩, ⟨"§ 35", "32", 0⟩, ⟨"§ 36, stk. 1", "34", 0⟩, ⟨"§ 36, stk. 1", "35", 0⟩, ⟨"§ 36, stk. 3", "36", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060022529
