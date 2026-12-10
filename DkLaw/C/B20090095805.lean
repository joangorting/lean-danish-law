import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20090095805
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240104529", "19 a", 4⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20090095805
