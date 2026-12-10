import DkLaw.Basic
import DkLaw.D.A19860060829

namespace DkLaw.C.B19320020805
open DkLaw

def extRefs_A19860060829_0 : List ExtParaRef := [⟨"§ 3", "A19860060829", "6", 0⟩]
def expectedExtFaults_A19860060829_0 : List ParaFault := []
theorem ext_verified_A19860060829_0 : checkExtParaRefsTo DkLaw.D.A19860060829.law extRefs_A19860060829_0 = expectedExtFaults_A19860060829_0 := by decide +kernel

end DkLaw.C.B19320020805
