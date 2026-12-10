import DkLaw.Basic
import DkLaw.D.A20210258230

namespace DkLaw.C.B20210270605
open DkLaw

def extRefs_A20210258230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210258230", "1", 0⟩]
def expectedExtFaults_A20210258230_0 : List ParaFault := []
theorem ext_verified_A20210258230_0 : checkExtParaRefsTo DkLaw.D.A20210258230.law extRefs_A20210258230_0 = expectedExtFaults_A20210258230_0 := by decide +kernel

end DkLaw.C.B20210270605
