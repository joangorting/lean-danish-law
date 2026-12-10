import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20210183205
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "86 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20210183205
