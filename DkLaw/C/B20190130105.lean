import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20190130105
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230034629", "26", 0⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20190130105
