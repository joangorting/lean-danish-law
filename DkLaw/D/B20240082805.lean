import DkLaw.Basic

namespace DkLaw.D.B20240082805
open DkLaw

def law : Law :=
  ⟨"B20240082805", "/eli/lta/2024/828", "BEKH",
   "Bekendtgørelse om redaktionel produktionsstøtte til publicistiske magasiner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 12, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 9", "4", 1⟩, ⟨"§ 4, stk. 10", "4", 1⟩, ⟨"§ 4, stk. 11", "4", 1⟩, ⟨"§ 4, stk. 12", "4", 1⟩, ⟨"§ 6, stk. 1", "15", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 7", "3", 2⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 3", "12", 2⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240082805
