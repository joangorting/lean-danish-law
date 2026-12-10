import DkLaw.Basic
import DkLaw.D.A20260065829

namespace DkLaw.C.B20200210005
open DkLaw

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260065829", "47", 3⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20200210005
