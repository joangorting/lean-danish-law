import DkLaw.Basic

namespace DkLaw.D.B20260113605
open DkLaw

def law : Law :=
  ⟨"B20260113605", "/eli/lta/2026/1136", "BEKH",
   "Bekendtgørelse om databestemmelser om offentligt tilgængelig infrastruktur for alternative drivmidler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 4⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 4⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 4⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 8", "4", 4⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 8", "6", 2⟩, ⟨"§ 8", "6", 4⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 3", "4", 1⟩, ⟨"§ 11, stk. 3", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260113605
