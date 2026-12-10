import DkLaw.Basic
import DkLaw.D.A20100153230

namespace DkLaw.C.B20110002005
open DkLaw

def extRefs_A20100153230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20100153230", "14", 0⟩]
def expectedExtFaults_A20100153230_0 : List ParaFault := []
theorem ext_verified_A20100153230_0 : checkExtParaRefsTo DkLaw.D.A20100153230.law extRefs_A20100153230_0 = expectedExtFaults_A20100153230_0 := by decide +kernel

end DkLaw.C.B20110002005
