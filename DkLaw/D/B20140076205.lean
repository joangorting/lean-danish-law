import DkLaw.Basic

namespace DkLaw.D.B20140076205
open DkLaw

def law : Law :=
  ⟨"B20140076205", "/eli/lta/2014/762", "BEKH",
   "Bekendtgørelse om danske UCITS’ anvendelse af afledte finansielle instrumenter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 5, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "12", 0⟩, ⟨"§ 2, stk. 1", "28", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "18", 0⟩, ⟨"§ 2, stk. 2", "29", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "139", 0⟩, ⟨"§ 3, stk. 1", "140", 0⟩, ⟨"§ 3, stk. 1", "141", 0⟩, ⟨"§ 3, stk. 1", "143", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 2", "139", 0⟩, ⟨"§ 3, stk. 2", "141", 0⟩, ⟨"§ 3, stk. 2", "143", 0⟩, ⟨"§ 3, stk. 2", "142", 2⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 2", "3", 1⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 21, stk. 4", "22", 3⟩, ⟨"§ 22, stk. 4", "21", 3⟩, ⟨"§ 24, stk. 2", "21", 3⟩, ⟨"§ 24, stk. 2", "22", 3⟩, ⟨"§ 26, stk. 5", "24", 0⟩, ⟨"§ 27, stk. 1", "26", 4⟩, ⟨"§ 27, stk. 1", "24", 1⟩, ⟨"§ 27, stk. 2", "24", 1⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 31", "29", 0⟩, ⟨"§ 33", "29", 0⟩, ⟨"§ 34", "29", 0⟩, ⟨"§ 35", "2", 1⟩, ⟨"§ 35", "19", 0⟩, ⟨"§ 35", "24", 1⟩, ⟨"§ 35", "25", 1⟩, ⟨"§ 35", "26", 2⟩, ⟨"§ 35", "26", 3⟩, ⟨"§ 35", "27", 1⟩, ⟨"§ 35", "28", 0⟩, ⟨"§ 35", "29", 0⟩, ⟨"§ 35", "30", 0⟩, ⟨"§ 35", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 139", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 140", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 141", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 143", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 139", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 141", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 143", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 142", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140076205
