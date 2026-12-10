import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20190123405
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20190123405
