import DkLaw.Basic

namespace DkLaw.D.B20250146505
open DkLaw

def law : Law :=
  ⟨"B20250146505", "/eli/lta/2025/1465", "BEKH",
   "Bekendtgørelse om Affaldsdatasystemet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 13", "5", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 1", "5", 3⟩, ⟨"§ 19, stk. 1", "6", 1⟩, ⟨"§ 19, stk. 1", "12", 1⟩, ⟨"§ 19, stk. 1", "12", 3⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 4", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250146505
