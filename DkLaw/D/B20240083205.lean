import DkLaw.Basic

namespace DkLaw.D.B20240083205
open DkLaw

def law : Law :=
  ⟨"B20240083205", "/eli/lta/2024/832", "BEKH",
   "Bekendtgørelse om valgret og valgbarhed til kommunale og regionale valg for statsborgere i Det Forenede Kongerige med fast bopæl i Danmark", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240083205
