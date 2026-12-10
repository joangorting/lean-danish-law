import DkLaw.Basic
import DkLaw.D.A20090027530

namespace DkLaw.C.B20090028105
open DkLaw

def extRefs_A20090027530_0 : List ExtParaRef := [⟨"§ 13", "A20090027530", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20090027530", "8", 0⟩]
def expectedExtFaults_A20090027530_0 : List ParaFault := []
theorem ext_verified_A20090027530_0 : checkExtParaRefsTo DkLaw.D.A20090027530.law extRefs_A20090027530_0 = expectedExtFaults_A20090027530_0 := by decide +kernel

end DkLaw.C.B20090028105
