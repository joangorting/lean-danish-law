import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20250147305
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "34 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "47", 1⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20250147305
