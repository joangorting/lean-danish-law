import DkLaw.Basic

namespace DkLaw.D.B20250082405
open DkLaw

def law : Law :=
  ⟨"B20250082405", "/eli/lta/2025/824", "BEKH",
   "Bekendtgørelse om forretningsorden for Energiklagenævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 16", "11", 0⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250082405
