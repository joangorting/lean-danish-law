import DkLaw.Basic
import DkLaw.D.A20230107829

namespace DkLaw.C.B20160078705
open DkLaw

def extRefs_A20230107829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230107829", "3", 2⟩]
def expectedExtFaults_A20230107829_0 : List ParaFault := []
theorem ext_verified_A20230107829_0 : checkExtParaRefsTo DkLaw.D.A20230107829.law extRefs_A20230107829_0 = expectedExtFaults_A20230107829_0 := by decide +kernel

end DkLaw.C.B20160078705
