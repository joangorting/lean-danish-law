import DkLaw.Basic

namespace DkLaw.D.B20240122105
open DkLaw

def law : Law :=
  ⟨"B20240122105", "/eli/lta/2024/1221", "BEKH",
   "Bekendtgørelse om affaldstilsyn", "Affaldstilsynsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240122105
