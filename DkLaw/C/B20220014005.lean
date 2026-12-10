import DkLaw.Basic
import DkLaw.D.A20220013829

namespace DkLaw.C.B20220014005
open DkLaw

def extRefs_A20220013829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220013829", "2", 0⟩]
def expectedExtFaults_A20220013829_0 : List ParaFault := []
theorem ext_verified_A20220013829_0 : checkExtParaRefsTo DkLaw.D.A20220013829.law extRefs_A20220013829_0 = expectedExtFaults_A20220013829_0 := by decide +kernel

end DkLaw.C.B20220014005
