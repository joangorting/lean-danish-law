import DkLaw.Basic

namespace DkLaw.D.B20250077005
open DkLaw

def law : Law :=
  ⟨"B20250077005", "/eli/lta/2025/770", "BEKH",
   "Bekendtgørelse om obligatorisk anvendelse af digital selvbetjening ved meddelelser, ansøgninger og anmeldelser efter skovloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250077005
