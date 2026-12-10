import DkLaw.Basic
import DkLaw.D.A20170003429

namespace DkLaw.C.B20150095105
open DkLaw

def extRefs_A20170003429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170003429", "2", 2⟩]
def expectedExtFaults_A20170003429_0 : List ParaFault := []
theorem ext_verified_A20170003429_0 : checkExtParaRefsTo DkLaw.D.A20170003429.law extRefs_A20170003429_0 = expectedExtFaults_A20170003429_0 := by decide +kernel

end DkLaw.C.B20150095105
