import DkLaw.Basic

namespace DkLaw.D.B20260024405
open DkLaw

def law : Law :=
  ⟨"B20260024405", "/eli/lta/2026/244", "BEKH",
   "Bekendtgørelse om Energistyrelsens opgaver og beføjelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "18", 0⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 16", "6", 3⟩, ⟨"§ 16", "6 a", 3⟩, ⟨"§ 16", "15", 3⟩, ⟨"§ 16", "15", 2⟩, ⟨"§ 16", "21", 1⟩, ⟨"§ 16", "24", 0⟩, ⟨"§ 20", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16", "§ 6, stk. 3", "stk_out_of_range"⟩, ⟨"§ 16", "§ 6 a", "missing_para"⟩, ⟨"§ 16", "§ 15, stk. 3", "stk_out_of_range"⟩, ⟨"§ 16", "§ 15, stk. 2", "stk_out_of_range"⟩, ⟨"§ 16", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260024405
