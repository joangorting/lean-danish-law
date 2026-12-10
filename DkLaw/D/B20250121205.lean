import DkLaw.Basic

namespace DkLaw.D.B20250121205
open DkLaw

def law : Law :=
  ⟨"B20250121205", "/eli/lta/2025/1212", "BEKH",
   "Bekendtgørelse om offentlige myndigheder, som Nationalt ID-center skal kunne betjene", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "40 i", 1⟩, ⟨"§ 1, stk. 3", "40 i", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 40 i", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 40 i", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250121205
