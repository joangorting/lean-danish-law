import DkLaw.Basic

namespace DkLaw.D.B20260082305
open DkLaw

def law : Law :=
  ⟨"B20260082305", "/eli/lta/2026/823", "BEKH",
   "Bekendtgørelse om statens voksenuddannelsesstøtte", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 4, []⟩ .leaf))) "41" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 3, []⟩ .leaf) "43" ⟨"active", 3, []⟩ .leaf) "44" ⟨"active", 2, []⟩ (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "15", 2⟩, ⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 1, stk. 4", "31", 0⟩, ⟨"§ 5, stk. 1", "27", 2⟩, ⟨"§ 5, stk. 3", "29", 2⟩, ⟨"§ 8, stk. 5", "10", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "23", 0⟩, ⟨"§ 15, stk. 1", "15", 4⟩, ⟨"§ 15, stk. 2", "1", 3⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 19, stk. 1", "2", 1⟩, ⟨"§ 19, stk. 1", "2", 2⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "15", 2⟩, ⟨"§ 21, stk. 1", "10", 1⟩, ⟨"§ 21, stk. 2", "23", 3⟩, ⟨"§ 21, stk. 2", "25", 3⟩, ⟨"§ 22", "10", 0⟩, ⟨"§ 22", "14", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26", "19", 0⟩, ⟨"§ 28", "29", 0⟩, ⟨"§ 28", "31", 0⟩, ⟨"§ 29, stk. 1", "6", 0⟩, ⟨"§ 30, stk. 2", "2", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 1", "29", 2⟩, ⟨"§ 31, stk. 1", "30", 1⟩, ⟨"§ 31, stk. 2", "29", 2⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 34, stk. 1", "32", 0⟩, ⟨"§ 36, stk. 1", "15", 0⟩, ⟨"§ 40, stk. 1", "1", 3⟩, ⟨"§ 44, stk. 1", "40", 0⟩, ⟨"§ 44, stk. 1", "41", 0⟩, ⟨"§ 45, stk. 1", "44", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260082305
