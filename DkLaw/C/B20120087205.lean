import DkLaw.Basic
import DkLaw.D.A20010034230

namespace DkLaw.C.B20120087205
open DkLaw

def extRefs_A20010034230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20010034230", "3", 6⟩]
def expectedExtFaults_A20010034230_0 : List ParaFault := []
theorem ext_verified_A20010034230_0 : checkExtParaRefsTo DkLaw.D.A20010034230.law extRefs_A20010034230_0 = expectedExtFaults_A20010034230_0 := by decide +kernel

end DkLaw.C.B20120087205
