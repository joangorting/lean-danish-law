import DkLaw.Basic

namespace DkLaw.D.B20220016205
open DkLaw

def law : Law :=
  ⟨"B20220016205", "/eli/lta/2022/162", "BEKH",
   "Bekendtgørelse om administration af tilskud fra Den Europæiske Regionalfond og Den Europæiske Socialfond Plus", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 5, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node .leaf "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8", "7", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 2", "9", 1⟩, ⟨"§ 21, stk. 2", "14", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 3", "29", 0⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 23, stk. 5", "23", 1⟩, ⟨"§ 23, stk. 5", "23", 4⟩, ⟨"§ 24, stk. 1", "23", 1⟩, ⟨"§ 24, stk. 1", "23", 4⟩, ⟨"§ 24, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "23", 4⟩, ⟨"§ 24, stk. 3", "23", 1⟩, ⟨"§ 24, stk. 3", "23", 4⟩, ⟨"§ 24, stk. 4", "23", 4⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 25", "23", 1⟩, ⟨"§ 25", "23", 4⟩, ⟨"§ 26, stk. 1", "23", 1⟩, ⟨"§ 26, stk. 1", "23", 4⟩, ⟨"§ 26, stk. 2", "23", 1⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 28, stk. 3", "26", 3⟩, ⟨"§ 29, stk. 2", "23", 1⟩, ⟨"§ 29, stk. 2", "23", 4⟩, ⟨"§ 29, stk. 3", "23", 1⟩, ⟨"§ 29, stk. 3", "23", 4⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32, stk. 2", "29", 0⟩, ⟨"§ 34, stk. 1", "33", 0⟩, ⟨"§ 34, stk. 1", "34", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220016205
