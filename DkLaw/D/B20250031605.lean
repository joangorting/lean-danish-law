import DkLaw.Basic

namespace DkLaw.D.B20250031605
open DkLaw

def law : Law :=
  ⟨"B20250031605", "/eli/lta/2025/316", "BEKH",
   "Bekendtgørelse om studie- og ordensregler m.v. i de gymnasiale uddannelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "8", 0⟩, ⟨"§ 2, stk. 1", "4", 2⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 9", "10", 2⟩, ⟨"§ 9", "10", 3⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 11, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "5", 2⟩, ⟨"§ 13, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250031605
