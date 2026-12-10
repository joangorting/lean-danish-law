import DkLaw.Basic

namespace DkLaw.D.B20230105505
open DkLaw

def law : Law :=
  ⟨"B20230105505", "/eli/lta/2023/1055", "BEKH",
   "Bekendtgørelse om tilskud til skolemælk 2023-2024", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 8", "15", 0⟩, ⟨"§ 8", "18", 0⟩, ⟨"§ 8", "19", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "5", 3⟩, ⟨"§ 14, stk. 2", "5", 3⟩, ⟨"§ 14, stk. 3", "15", 0⟩, ⟨"§ 14, stk. 3", "18", 0⟩, ⟨"§ 14, stk. 4", "5", 3⟩, ⟨"§ 14, stk. 4", "19", 0⟩, ⟨"§ 15", "18", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "5", 3⟩, ⟨"§ 20", "14", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "5", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230105505
