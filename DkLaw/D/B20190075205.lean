import DkLaw.Basic

namespace DkLaw.D.B20190075205
open DkLaw

def law : Law :=
  ⟨"B20190075205", "/eli/lta/2019/752", "BEKH",
   "Bekendtgørelse om sikkerhedskontrolforpligtelser for den fredelige udnyttelse af nukleart materiale mv. i Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 3", "3", 4⟩, ⟨"§ 10, stk. 5", "15", 3⟩, ⟨"§ 10, stk. 6", "10", 1⟩, ⟨"§ 11, stk. 2", "15", 3⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "20", 0⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "20", 0⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 1", "7", 1⟩, ⟨"§ 14, stk. 1", "20", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "20", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 16", "18", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "18", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "4", 1⟩, ⟨"§ 20", "7", 1⟩, ⟨"§ 21, stk. 1", "7", 1⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 23", "21", 1⟩, ⟨"§ 23", "22", 1⟩, ⟨"§ 23", "14", 0⟩, ⟨"§ 24", "21", 1⟩, ⟨"§ 24", "22", 1⟩, ⟨"§ 25, stk. 1", "4", 1⟩, ⟨"§ 25, stk. 1", "7", 1⟩, ⟨"§ 25, stk. 1", "20", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26", "4", 1⟩, ⟨"§ 26", "7", 1⟩, ⟨"§ 26", "20", 0⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 26", "25", 3⟩, ⟨"§ 26", "10", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 4", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190075205
