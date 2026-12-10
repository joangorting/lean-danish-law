import DkLaw.Basic
import DkLaw.D.A20220118429

namespace DkLaw.C.B20220084905
open DkLaw

def extRefs_A20220118429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220118429", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20220118429", "22", 6⟩]
def expectedExtFaults_A20220118429_0 : List ParaFault := []
theorem ext_verified_A20220118429_0 : checkExtParaRefsTo DkLaw.D.A20220118429.law extRefs_A20220118429_0 = expectedExtFaults_A20220118429_0 := by decide +kernel

end DkLaw.C.B20220084905
