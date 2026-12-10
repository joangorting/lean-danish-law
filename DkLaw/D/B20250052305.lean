import DkLaw.Basic

namespace DkLaw.D.B20250052305
open DkLaw

def law : Law :=
  ⟨"B20250052305", "/eli/lta/2025/523", "BEKH",
   "Bekendtgørelse om kritisk resistent salmonella hos fjerkræ, kvæg og grise", "Resistensbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "4", 2⟩, ⟨"§ 12, stk. 2", "6", 3⟩, ⟨"§ 12, stk. 2", "9", 2⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250052305
