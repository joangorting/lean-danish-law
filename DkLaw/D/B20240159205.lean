import DkLaw.Basic

namespace DkLaw.D.B20240159205
open DkLaw

def law : Law :=
  ⟨"B20240159205", "/eli/lta/2024/1592", "BEKH",
   "Bekendtgørelse om bistandsværger beskikket i medfør af kriminallov for Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "18", 0⟩, ⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 4, stk. 1", "157", 0⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 3", "18", 0⟩, ⟨"§ 10, stk. 3", "359", 1⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 14", "10", 3⟩, ⟨"§ 14", "11", 2⟩, ⟨"§ 20, stk. 3", "2", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "21", 1⟩, ⟨"§ 23, stk. 1", "21", 2⟩, ⟨"§ 23, stk. 1", "22", 1⟩, ⟨"§ 23, stk. 2", "21", 1⟩, ⟨"§ 23, stk. 2", "21", 2⟩, ⟨"§ 23, stk. 2", "21", 3⟩, ⟨"§ 23, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 4", "18", 0⟩, ⟨"§ 23, stk. 4", "21", 1⟩, ⟨"§ 23, stk. 4", "21", 2⟩, ⟨"§ 23, stk. 4", "22", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 157", "missing_para"⟩, ⟨"§ 10, stk. 3", "§ 359", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240159205
