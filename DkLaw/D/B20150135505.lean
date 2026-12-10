import DkLaw.Basic

namespace DkLaw.D.B20150135505
open DkLaw

def law : Law :=
  ⟨"B20150135505", "/eli/lta/2015/1355", "BEKH",
   "Bekendtgørelse om mærkning m.v. af fødevarer", "Mærkningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 6, []⟩ (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "10", 0⟩, ⟨"§ 1, stk. 1", "15", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 18", "16", 1⟩, ⟨"§ 19", "16", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 25, stk. 4", "3", 1⟩, ⟨"§ 25, stk. 4", "6", 0⟩, ⟨"§ 25, stk. 4", "8", 0⟩, ⟨"§ 25, stk. 4", "10", 0⟩, ⟨"§ 25, stk. 4", "12", 0⟩, ⟨"§ 25, stk. 4", "13", 1⟩, ⟨"§ 25, stk. 4", "13", 2⟩, ⟨"§ 25, stk. 4", "15", 1⟩, ⟨"§ 25, stk. 4", "15", 2⟩, ⟨"§ 25, stk. 4", "16", 0⟩, ⟨"§ 25, stk. 4", "20", 0⟩, ⟨"§ 25, stk. 4", "21", 1⟩, ⟨"§ 25, stk. 4", "21", 3⟩, ⟨"§ 25, stk. 4", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150135505
