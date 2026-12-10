import DkLaw.Basic
import DkLaw.D.A20250031829

namespace DkLaw.C.B20250013605
open DkLaw

def extRefs_A20250031829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250031829", "3 d", 4⟩]
def expectedExtFaults_A20250031829_0 : List ParaFault := []
theorem ext_verified_A20250031829_0 : checkExtParaRefsTo DkLaw.D.A20250031829.law extRefs_A20250031829_0 = expectedExtFaults_A20250031829_0 := by decide +kernel

end DkLaw.C.B20250013605
