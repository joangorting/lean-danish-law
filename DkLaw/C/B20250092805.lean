import DkLaw.Basic
import DkLaw.D.A20150052430

namespace DkLaw.C.B20250092805
open DkLaw

def extRefs_A20150052430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150052430", "6", 3⟩]
def expectedExtFaults_A20150052430_0 : List ParaFault := []
theorem ext_verified_A20150052430_0 : checkExtParaRefsTo DkLaw.D.A20150052430.law extRefs_A20150052430_0 = expectedExtFaults_A20150052430_0 := by decide +kernel

end DkLaw.C.B20250092805
