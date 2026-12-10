import DkLaw.Basic

namespace DkLaw.D.B20230172605
open DkLaw

def law : Law :=
  ⟨"B20230172605", "/eli/lta/2023/1726", "BEKH",
   "Bekendtgørelse om tilskud til ekstensivering med slæt for 2024", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 3", "4", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 3", "7", 1⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 16, stk. 1", "17", 1⟩, ⟨"§ 16, stk. 2", "17", 2⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "24", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17, stk. 1", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230172605
