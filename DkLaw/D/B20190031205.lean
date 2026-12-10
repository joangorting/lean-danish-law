import DkLaw.Basic

namespace DkLaw.D.B20190031205
open DkLaw

def law : Law :=
  ⟨"B20190031205", "/eli/lta/2019/312", "BEKH",
   "Bekendtgørelse om hovedstadsområdets planlægning (Fingerplan 2019 – landsplandirektiv for hovedstadsområdets planlægning)", "Fingerplan 2019",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 11, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 9, []⟩ (.node (.node (.node (.node .leaf "18 a" ⟨"active", 7, []⟩ .leaf) "19" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "22" ⟨"active", 9, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "34 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34 b" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 11, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "6", 7⟩, ⟨"§ 6, stk. 1", "6", 8⟩, ⟨"§ 6, stk. 1", "6", 9⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 1", "11", 6⟩, ⟨"§ 11, stk. 1", "11", 7⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 18, stk. 5", "24", 0⟩, ⟨"§ 18, stk. 6", "24", 0⟩, ⟨"§ 18, stk. 7", "24", 0⟩, ⟨"§ 18, stk. 7", "36", 1⟩, ⟨"§ 18 a, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 3", "24", 0⟩, ⟨"§ 19, stk. 4", "24", 0⟩, ⟨"§ 19, stk. 5", "24", 0⟩, ⟨"§ 19, stk. 5", "36", 1⟩, ⟨"§ 22, stk. 1", "22", 4⟩, ⟨"§ 22, stk. 1", "22", 5⟩, ⟨"§ 22, stk. 1", "22", 6⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 1", "26", 0⟩, ⟨"§ 24, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "7", 0⟩, ⟨"§ 30, stk. 1", "11", 0⟩, ⟨"§ 30, stk. 1", "13", 2⟩, ⟨"§ 30, stk. 2", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18, stk. 7", "§ 36", "missing_para"⟩, ⟨"§ 19, stk. 5", "§ 36", "missing_para"⟩, ⟨"§ 30, stk. 1", "§ 13, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190031205
