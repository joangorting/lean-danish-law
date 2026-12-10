import DkLaw.Basic
import DkLaw.D.A20140016430

namespace DkLaw.C.B20250095605
open DkLaw

def extRefs_A20140016430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140016430", "4", 3⟩]
def expectedExtFaults_A20140016430_0 : List ParaFault := []
theorem ext_verified_A20140016430_0 : checkExtParaRefsTo DkLaw.D.A20140016430.law extRefs_A20140016430_0 = expectedExtFaults_A20140016430_0 := by decide +kernel

end DkLaw.C.B20250095605
