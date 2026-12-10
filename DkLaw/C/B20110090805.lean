import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20110090805
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20240100829", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "91", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20110090805
