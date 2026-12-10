import DkLaw.Basic
import DkLaw.D.A20260096429

namespace DkLaw.C.B20100055405
open DkLaw

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096429", "2", 2⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20100055405
