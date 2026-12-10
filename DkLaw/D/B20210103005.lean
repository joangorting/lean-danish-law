import DkLaw.Basic

namespace DkLaw.D.B20210103005
open DkLaw

def law : Law :=
  ⟨"B20210103005", "/eli/lta/2021/1030", "BEKH",
   "Bekendtgørelse om registreringsafgift", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)))) "29" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 3, []⟩ (.node .leaf "38" ⟨"active", 3, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 2, []⟩ (.node .leaf "42" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "1", 5⟩, ⟨"§ 11", "1", 5⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 4", "21", 0⟩, ⟨"§ 27", "31", 0⟩, ⟨"§ 29, stk. 1", "29", 3⟩, ⟨"§ 29, stk. 2", "26", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 41, stk. 1", "19", 4⟩, ⟨"§ 41, stk. 1", "22", 4⟩, ⟨"§ 41, stk. 1", "25", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10", "§ 1, stk. 5", "stk_out_of_range"⟩, ⟨"§ 11", "§ 1, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210103005
