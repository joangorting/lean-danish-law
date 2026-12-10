import DkLaw.Basic

namespace DkLaw.D.B20240078805
open DkLaw

def law : Law :=
  ⟨"B20240078805", "/eli/lta/2024/788", "BEKH",
   "Bekendtgørelse for Færøerne om løsladelse af dømte, der udstår fængselsstraf (løsladelsesbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 6, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "79 e", 1⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "4", 2⟩, ⟨"§ 10, stk. 2", "28", 0⟩, ⟨"§ 12, stk. 1", "29", 2⟩, ⟨"§ 12, stk. 1", "29", 3⟩, ⟨"§ 12, stk. 1", "29", 4⟩, ⟨"§ 12, stk. 1", "29", 5⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "29", 2⟩, ⟨"§ 13", "29", 3⟩, ⟨"§ 13", "29", 4⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 3", "26", 1⟩, ⟨"§ 17, stk. 3", "79 d", 0⟩, ⟨"§ 18", "5", 0⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25", "26", 0⟩, ⟨"§ 25", "28", 0⟩, ⟨"§ 26, stk. 1", "9", 0⟩, ⟨"§ 26, stk. 1", "8", 1⟩, ⟨"§ 26, stk. 1", "8", 2⟩, ⟨"§ 26, stk. 2", "6", 0⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 28, stk. 3", "8", 2⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29", "26", 0⟩, ⟨"§ 29", "28", 2⟩, ⟨"§ 35", "19", 0⟩, ⟨"§ 35", "21", 0⟩, ⟨"§ 35", "22", 0⟩, ⟨"§ 35", "23", 0⟩, ⟨"§ 35", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 79 e", "missing_para"⟩, ⟨"§ 12, stk. 1", "§ 29, stk. 2", "stk_out_of_range"⟩, ⟨"§ 12, stk. 1", "§ 29, stk. 3", "stk_out_of_range"⟩, ⟨"§ 12, stk. 1", "§ 29, stk. 4", "stk_out_of_range"⟩, ⟨"§ 12, stk. 1", "§ 29, stk. 5", "stk_out_of_range"⟩, ⟨"§ 13", "§ 29, stk. 2", "stk_out_of_range"⟩, ⟨"§ 13", "§ 29, stk. 3", "stk_out_of_range"⟩, ⟨"§ 13", "§ 29, stk. 4", "stk_out_of_range"⟩, ⟨"§ 17, stk. 3", "§ 79 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240078805
