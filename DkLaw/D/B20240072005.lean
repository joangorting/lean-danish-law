import DkLaw.Basic

namespace DkLaw.D.B20240072005
open DkLaw

def law : Law :=
  ⟨"B20240072005", "/eli/lta/2024/720", "BEKH",
   "Bekendtgørelse om udskydelse af ophævelse af særlige pasnings- og undervisningsmuligheder til fordrevne børn og unge fra Ukraine", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240072005
