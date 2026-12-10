import DkLaw.Basic
import DkLaw.D.A20260043329

namespace DkLaw.C.B20230076805
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043329", "15 a", 3⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20230076805
