import DkLaw.Basic

namespace DkLaw.D.B20260051905
open DkLaw

def law : Law :=
  ⟨"B20260051905", "/eli/lta/2026/519", "BEKH",
   "Bekendtgørelse om Tilbudsportalen", "Tilbudsportalbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 3⟩, ⟨"§ 2, stk. 2", "5", 3⟩, ⟨"§ 2, stk. 2", "6", 3⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 2", "9", 0⟩, ⟨"§ 6, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 4", "9", 0⟩, ⟨"§ 9, stk. 4", "10", 0⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 3", "3", 1⟩, ⟨"§ 10, stk. 4", "3", 3⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 14", "11", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 2", "6", 0⟩, ⟨"§ 16, stk. 4", "4", 0⟩, ⟨"§ 16, stk. 4", "6", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 2", "6", 0⟩, ⟨"§ 17, stk. 4", "4", 0⟩, ⟨"§ 17, stk. 4", "6", 0⟩, ⟨"§ 17, stk. 6", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260051905
