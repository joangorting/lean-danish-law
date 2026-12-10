import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20160160605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066729", "4", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20160160605
