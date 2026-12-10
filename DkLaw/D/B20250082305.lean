import DkLaw.Basic

namespace DkLaw.D.B20250082305
open DkLaw

def law : Law :=
  ⟨"B20250082305", "/eli/lta/2025/823", "BEKH",
   "Bekendtgørelse om gebyr for Vandsektortilsynets opgavevaretagelse efter lov om forsyning med teknisk vand", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 2, stk. 4", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250082305
