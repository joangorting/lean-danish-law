import DkLaw.Basic
import DkLaw.D.A20170167230

namespace DkLaw.C.B20220084305
open DkLaw

def extRefs_A20170167230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170167230", "2", 0⟩]
def expectedExtFaults_A20170167230_0 : List ParaFault := []
theorem ext_verified_A20170167230_0 : checkExtParaRefsTo DkLaw.D.A20170167230.law extRefs_A20170167230_0 = expectedExtFaults_A20170167230_0 := by decide +kernel

end DkLaw.C.B20220084305
