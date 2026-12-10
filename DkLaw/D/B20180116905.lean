import DkLaw.Basic

namespace DkLaw.D.B20180116905
open DkLaw

def law : Law :=
  ⟨"B20180116905", "/eli/lta/2018/1169", "BEKH",
   "Bekendtgørelse om pædagogikum i de gymnasiale uddannelser", "Pædagogikumbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "28", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "16", 4⟩, ⟨"§ 3, stk. 1", "16", 5⟩, ⟨"§ 3, stk. 3", "21", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 4", "8", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 5", "9", 0⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 2", "14", 3⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "20", 0⟩, ⟨"§ 17, stk. 1", "19", 0⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 19", "17", 1⟩, ⟨"§ 20, stk. 2", "3", 3⟩, ⟨"§ 21, stk. 1", "16", 2⟩, ⟨"§ 21, stk. 4", "17", 1⟩, ⟨"§ 22", "17", 1⟩, ⟨"§ 23, stk. 2", "8", 1⟩, ⟨"§ 23, stk. 3", "31", 0⟩, ⟨"§ 24", "23", 1⟩, ⟨"§ 25, stk. 1", "5", 1⟩, ⟨"§ 25, stk. 1", "6", 1⟩, ⟨"§ 25, stk. 2", "27", 0⟩, ⟨"§ 26", "4", 0⟩, ⟨"§ 27", "4", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "4", 0⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 31, stk. 1", "11", 0⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 33, stk. 2", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180116905
