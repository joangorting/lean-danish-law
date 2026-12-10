import DkLaw.Basic
import DkLaw.D.A20170013630

namespace DkLaw.C.B20240114705
open DkLaw

def extRefs_A20170013630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170013630", "12", 4⟩]
def expectedExtFaults_A20170013630_0 : List ParaFault := []
theorem ext_verified_A20170013630_0 : checkExtParaRefsTo DkLaw.D.A20170013630.law extRefs_A20170013630_0 = expectedExtFaults_A20170013630_0 := by decide +kernel

end DkLaw.C.B20240114705
