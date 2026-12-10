import DkLaw.Basic
import DkLaw.D.A20210143630

namespace DkLaw.C.B20210244905
open DkLaw

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210143630", "18", 2⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

end DkLaw.C.B20210244905
