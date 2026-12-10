import DkLaw.Basic
import DkLaw.D.A20240006429

namespace DkLaw.C.B20170056905
open DkLaw

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006429", "7", 0⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20170056905
