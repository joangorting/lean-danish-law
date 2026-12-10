import DkLaw.Basic

namespace DkLaw.D.B20230146305
open DkLaw

def law : Law :=
  ⟨"B20230146305", "/eli/lta/2023/1463", "BEKH",
   "Bekendtgørelse om lægeundersøgelse af søfarende og fiskere", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)))) "29" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node (.node .leaf "32" ⟨"active", 8, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 3, []⟩ .leaf))) "39" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node .leaf "42" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 5, stk. 1", "13", 0⟩, ⟨"§ 5, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 1", "15", 0⟩, ⟨"§ 5, stk. 3", "19", 6⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "19", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 2", "6", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 6", "19", 1⟩, ⟨"§ 20, stk. 4", "5", 2⟩, ⟨"§ 23, stk. 1", "6", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 2", "9", 0⟩, ⟨"§ 23, stk. 3", "19", 1⟩, ⟨"§ 23, stk. 4", "11", 3⟩, ⟨"§ 25", "5", 3⟩, ⟨"§ 25", "14", 0⟩, ⟨"§ 26", "19", 1⟩, ⟨"§ 28", "12", 1⟩, ⟨"§ 28", "14", 1⟩, ⟨"§ 29, stk. 2", "23", 0⟩, ⟨"§ 29, stk. 2", "26", 0⟩, ⟨"§ 32, stk. 4", "19", 1⟩, ⟨"§ 32, stk. 4", "32", 3⟩, ⟨"§ 32, stk. 6", "19", 3⟩, ⟨"§ 32, stk. 7", "11", 3⟩, ⟨"§ 33", "32", 4⟩, ⟨"§ 33", "32", 5⟩, ⟨"§ 34", "32", 1⟩, ⟨"§ 34", "32", 3⟩, ⟨"§ 35", "32", 5⟩, ⟨"§ 37", "5", 2⟩, ⟨"§ 37", "19", 4⟩, ⟨"§ 37", "19", 5⟩, ⟨"§ 37", "21", 1⟩, ⟨"§ 37", "21", 2⟩, ⟨"§ 38, stk. 1", "3", 1⟩, ⟨"§ 38, stk. 1", "3", 5⟩, ⟨"§ 38, stk. 1", "21", 3⟩, ⟨"§ 38, stk. 1", "32", 1⟩, ⟨"§ 38, stk. 1", "32", 2⟩, ⟨"§ 38, stk. 1", "32", 3⟩, ⟨"§ 38, stk. 1", "37", 0⟩, ⟨"§ 38, stk. 3", "38", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230146305
