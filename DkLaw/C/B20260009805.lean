import DkLaw.Basic
import DkLaw.D.A20060022529

namespace DkLaw.C.B20260009805
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060022529", "13", 5⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

end DkLaw.C.B20260009805
