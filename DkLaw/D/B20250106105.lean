import DkLaw.Basic

namespace DkLaw.D.B20250106105
open DkLaw

def law : Law :=
  ⟨"B20250106105", "/eli/lta/2025/1061", "BEKH",
   "Bekendtgørelse om undervisning af personale, der betjener renseanlæg for spildevand", "Driftslederbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 8", "11", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 17, stk. 1", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250106105
