import DkLaw.Basic
import DkLaw.D.A20240061430

namespace DkLaw.C.B20250051005
open DkLaw

def extRefs_A20240061430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061430", "3", 1⟩]
def expectedExtFaults_A20240061430_0 : List ParaFault := []
theorem ext_verified_A20240061430_0 : checkExtParaRefsTo DkLaw.D.A20240061430.law extRefs_A20240061430_0 = expectedExtFaults_A20240061430_0 := by decide +kernel

end DkLaw.C.B20250051005
