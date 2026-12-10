import DkLaw.Basic
import DkLaw.D.A20050139630

namespace DkLaw.C.B20110041905
open DkLaw

def extRefs_A20050139630_0 : List ExtParaRef := [⟨"§ 1", "A20050139630", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20050139630", "4", 0⟩]
def expectedExtFaults_A20050139630_0 : List ParaFault := []
theorem ext_verified_A20050139630_0 : checkExtParaRefsTo DkLaw.D.A20050139630.law extRefs_A20050139630_0 = expectedExtFaults_A20050139630_0 := by decide +kernel

end DkLaw.C.B20110041905
