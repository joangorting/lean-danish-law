import DkLaw.Basic
import DkLaw.D.A20140071530

namespace DkLaw.C.B20160161605
open DkLaw

def extRefs_A20140071530_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20140071530", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20140071530", "2", 6⟩]
def expectedExtFaults_A20140071530_0 : List ParaFault := []
theorem ext_verified_A20140071530_0 : checkExtParaRefsTo DkLaw.D.A20140071530.law extRefs_A20140071530_0 = expectedExtFaults_A20140071530_0 := by decide +kernel

end DkLaw.C.B20160161605
