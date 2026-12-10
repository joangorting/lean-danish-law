import DkLaw.Basic
import DkLaw.D.A20170153230

namespace DkLaw.C.B20170157605
open DkLaw

def extRefs_A20170153230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170153230", "17", 5⟩]
def expectedExtFaults_A20170153230_0 : List ParaFault := []
theorem ext_verified_A20170153230_0 : checkExtParaRefsTo DkLaw.D.A20170153230.law extRefs_A20170153230_0 = expectedExtFaults_A20170153230_0 := by decide +kernel

end DkLaw.C.B20170157605
