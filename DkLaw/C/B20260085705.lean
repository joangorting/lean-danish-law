import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20260085705
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "34", 5⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20260085705
