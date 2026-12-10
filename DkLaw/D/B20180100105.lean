import DkLaw.Basic

namespace DkLaw.D.B20180100105
open DkLaw

def law : Law :=
  ⟨"B20180100105", "/eli/lta/2018/1001", "BEKH",
   "Bekendtgørelse om anvendelse af affald til jordbrugsformål", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 4, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 3", "13", 3⟩, ⟨"§ 5, stk. 3", "14", 2⟩, ⟨"§ 5, stk. 3", "14", 3⟩, ⟨"§ 5, stk. 3", "15", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 3", "14", 6⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 6", "13", 3⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 21", "22", 0⟩, ⟨"§ 21", "24", 0⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 23", "14", 3⟩, ⟨"§ 28, stk. 2", "7", 0⟩, ⟨"§ 28, stk. 2", "9", 0⟩, ⟨"§ 30", "10", 0⟩, ⟨"§ 30", "11", 0⟩, ⟨"§ 30", "28", 0⟩, ⟨"§ 30", "6", 0⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 31, stk. 1", "5", 1⟩, ⟨"§ 31, stk. 1", "6", 2⟩, ⟨"§ 31, stk. 1", "7", 1⟩, ⟨"§ 31, stk. 1", "10", 1⟩, ⟨"§ 31, stk. 1", "10", 2⟩, ⟨"§ 31, stk. 1", "10", 3⟩, ⟨"§ 31, stk. 1", "10", 4⟩, ⟨"§ 31, stk. 1", "11", 1⟩, ⟨"§ 31, stk. 1", "11", 2⟩, ⟨"§ 31, stk. 1", "13", 1⟩, ⟨"§ 31, stk. 1", "13", 2⟩, ⟨"§ 31, stk. 1", "13", 3⟩, ⟨"§ 31, stk. 1", "14", 1⟩, ⟨"§ 31, stk. 1", "14", 2⟩, ⟨"§ 31, stk. 1", "14", 3⟩, ⟨"§ 31, stk. 1", "14", 4⟩, ⟨"§ 31, stk. 1", "15", 1⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "18", 0⟩, ⟨"§ 31, stk. 1", "20", 0⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 1", "23", 0⟩, ⟨"§ 31, stk. 1", "24", 0⟩, ⟨"§ 31, stk. 1", "25", 0⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180100105
