import DkLaw.Basic

namespace DkLaw.D.B20250149805
open DkLaw

def law : Law :=
  ⟨"B20250149805", "/eli/lta/2025/1498", "BEKH",
   "Bekendtgørelse om gebyr for myndighedsbehandling i Energistyrelsen efter lov om miljøvurderinger vedrørende projekt om etablering af brintinfrastruktur fra Danmark til Tyskland med Energinet som byghe", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250149805
