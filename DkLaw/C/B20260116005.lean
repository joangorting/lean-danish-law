import DkLaw.Basic
import DkLaw.D.A20180002729

namespace DkLaw.C.B20260116005
open DkLaw

def extRefs_A20180002729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180002729", "8", 0⟩]
def expectedExtFaults_A20180002729_0 : List ParaFault := []
theorem ext_verified_A20180002729_0 : checkExtParaRefsTo DkLaw.D.A20180002729.law extRefs_A20180002729_0 = expectedExtFaults_A20180002729_0 := by decide +kernel

end DkLaw.C.B20260116005
