import DkLaw.Basic

namespace DkLaw.D.B20160160705
open DkLaw

def law : Law :=
  ⟨"B20160160705", "/eli/lta/2016/1607", "BEKH",
   "Bekendtgørelse for Færøerne om godkendelse som adoptant", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "30" ⟨"active", 5, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 2, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 4", "8", 2⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 13, stk. 2", "29", 0⟩, ⟨"§ 13, stk. 2", "30", 0⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 15", "30", 0⟩, ⟨"§ 16", "2", 1⟩, ⟨"§ 16", "31", 0⟩, ⟨"§ 17", "2", 1⟩, ⟨"§ 17", "29", 0⟩, ⟨"§ 17", "30", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 0⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23, stk. 3", "20", 0⟩, ⟨"§ 23, stk. 3", "21", 0⟩, ⟨"§ 23, stk. 3", "22", 0⟩, ⟨"§ 24, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 2", "18", 0⟩, ⟨"§ 25", "30", 0⟩, ⟨"§ 25", "20", 0⟩, ⟨"§ 25", "22", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 29", "30", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 32", "2", 1⟩, ⟨"§ 33", "2", 1⟩, ⟨"§ 39, stk. 4", "25 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 39, stk. 4", "§ 25 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160160705
