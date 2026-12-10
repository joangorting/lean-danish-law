import DkLaw.Basic

namespace DkLaw.D.B20210167505
open DkLaw

def law : Law :=
  ⟨"B20210167505", "/eli/lta/2021/1675", "BEKH",
   "Bekendtgørelse om kommunalbestyrelsernes opkrævning af tilbagebetalingskrav efter repatrieringsloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "17", 0⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 12", "5", 1⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210167505
