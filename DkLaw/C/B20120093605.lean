import DkLaw.Basic
import DkLaw.D.A20120054630

namespace DkLaw.C.B20120093605
open DkLaw

def extRefs_A20120054630_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20120054630", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20120054630", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20120054630", "9", 0⟩]
def expectedExtFaults_A20120054630_0 : List ParaFault := []
theorem ext_verified_A20120054630_0 : checkExtParaRefsTo DkLaw.D.A20120054630.law extRefs_A20120054630_0 = expectedExtFaults_A20120054630_0 := by decide +kernel

end DkLaw.C.B20120093605
