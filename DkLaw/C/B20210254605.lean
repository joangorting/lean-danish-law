import DkLaw.Basic
import DkLaw.D.A20220165629

namespace DkLaw.C.B20210254605
open DkLaw

def extRefs_A20220165629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220165629", "10", 4⟩]
def expectedExtFaults_A20220165629_0 : List ParaFault := []
theorem ext_verified_A20220165629_0 : checkExtParaRefsTo DkLaw.D.A20220165629.law extRefs_A20220165629_0 = expectedExtFaults_A20220165629_0 := by decide +kernel

end DkLaw.C.B20210254605
