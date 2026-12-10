import DkLaw.Basic

namespace DkLaw.D.B20260011405
open DkLaw

def law : Law :=
  ⟨"B20260011405", "/eli/lta/2026/114", "BEKH",
   "Bekendtgørelse om tilskud til konverteringer til varmepumper i bygninger til helårsbeboelse", "Varmepumpepuljen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "11", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "1", 3⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 2⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 2", "1", 2⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "1", 2⟩, ⟨"§ 10, stk. 5", "1", 2⟩, ⟨"§ 11", "4", 1⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "4", 1⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "18", 0⟩, ⟨"§ 14", "19", 0⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 2", "14", 0⟩, ⟨"§ 20, stk. 3", "18", 2⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 25, stk. 1", "20", 3⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 1", "6", 0⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 1", "17", 0⟩, ⟨"§ 27, stk. 1", "19", 0⟩, ⟨"§ 27, stk. 1", "8", 2⟩, ⟨"§ 27, stk. 1", "18", 3⟩, ⟨"§ 27, stk. 1", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260011405
