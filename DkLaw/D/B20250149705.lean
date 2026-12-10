import DkLaw.Basic

namespace DkLaw.D.B20250149705
open DkLaw

def law : Law :=
  ⟨"B20250149705", "/eli/lta/2025/1497", "BEKH",
   "Bekendtgørelse om forsøg, som tidligere var omfattet af frikommuneforsøg II på beskæftigelses- og sygedagpengeområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "2", 0⟩, ⟨"§ 1, stk. 5", "4", 0⟩, ⟨"§ 1, stk. 5", "7", 0⟩, ⟨"§ 1, stk. 5", "5", 0⟩, ⟨"§ 1, stk. 5", "6", 0⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250149705
