import DkLaw.Basic

namespace DkLaw.D.B20190117405
open DkLaw

def law : Law :=
  ⟨"B20190117405", "/eli/lta/2019/1174", "BEKH",
   "Bekendtgørelse om kompensation til handicappede i erhverv m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 5, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 5, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 5, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 3, stk. 1", "8", 2⟩, ⟨"§ 3, stk. 1", "6", 3⟩, ⟨"§ 3, stk. 1", "8", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 6", "11", 1⟩, ⟨"§ 12, stk. 6", "16", 1⟩, ⟨"§ 12, stk. 6", "12", 3⟩, ⟨"§ 12, stk. 6", "12", 4⟩, ⟨"§ 13, stk. 2", "15", 0⟩, ⟨"§ 15, stk. 3", "16", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "12", 4⟩, ⟨"§ 25, stk. 2", "12", 4⟩, ⟨"§ 25, stk. 5", "21", 1⟩, ⟨"§ 26, stk. 1", "12", 4⟩, ⟨"§ 26, stk. 2", "21", 4⟩, ⟨"§ 30", "16", 0⟩, ⟨"§ 30", "10", 0⟩, ⟨"§ 32", "12", 3⟩, ⟨"§ 32", "12", 4⟩, ⟨"§ 36, stk. 1", "6", 2⟩, ⟨"§ 36, stk. 1", "6", 3⟩, ⟨"§ 36, stk. 1", "8", 2⟩, ⟨"§ 36, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190117405
