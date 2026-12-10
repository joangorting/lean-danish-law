import DkLaw.Basic

namespace DkLaw.D.B20230124005
open DkLaw

def law : Law :=
  ⟨"B20230124005", "/eli/lta/2023/1240", "BEKH",
   "Bekendtgørelse om tilskud til investering i udvalgte miljø- og klimateknologier 2023", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 11, stk. 3", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "3", 1⟩, ⟨"§ 14", "17", 1⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 3", "13", 0⟩, ⟨"§ 17, stk. 3", "11", 0⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 20, stk. 1", "20", 3⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 2", "14", 0⟩, ⟨"§ 20, stk. 3", "14", 0⟩, ⟨"§ 22, stk. 3", "15", 2⟩, ⟨"§ 22, stk. 4", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230124005
