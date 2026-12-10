import DkLaw.Basic

namespace DkLaw.D.B20230035405
open DkLaw

def law : Law :=
  ⟨"B20230035405", "/eli/lta/2023/354", "BEKH",
   "Bekendtgørelse om tilskud til investering i udvalgte miljø- og klimateknologier 2022", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 3", "1", 2⟩, ⟨"§ 7, stk. 5", "1", 2⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14", "1", 2⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "3", 1⟩, ⟨"§ 15", "18", 1⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 18, stk. 2", "10", 0⟩, ⟨"§ 18, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 3", "12", 0⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "21", 2⟩, ⟨"§ 21, stk. 1", "21", 3⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 1", "18", 2⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 3", "15", 0⟩, ⟨"§ 23, stk. 3", "16", 2⟩, ⟨"§ 23, stk. 4", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230035405
