import DkLaw.Basic

namespace DkLaw.D.B20250126405
open DkLaw

def law : Law :=
  ⟨"B20250126405", "/eli/lta/2025/1264", "BEKH",
   "Bekendtgørelse om Revisornævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "13 a", 0⟩, ⟨"§ 2, stk. 3", "11", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 4", "1", 1⟩, ⟨"§ 4, stk. 4", "11", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 3", "2", 1⟩, ⟨"§ 6, stk. 1", "16", 3⟩, ⟨"§ 11", "1", 1⟩, ⟨"§ 11", "1", 3⟩, ⟨"§ 20, stk. 1", "1", 1⟩, ⟨"§ 20, stk. 1", "1", 3⟩, ⟨"§ 20, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 13 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250126405
