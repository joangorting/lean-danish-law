import DkLaw.Basic
import DkLaw.D.A20220118429

namespace DkLaw.C.B20220084805
open DkLaw

def extRefs_A20220118429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20220118429", "2", 3⟩, ⟨"§ 4, stk. 2", "A20220118429", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20220118429", "11", 5⟩]
def expectedExtFaults_A20220118429_0 : List ParaFault := []
theorem ext_verified_A20220118429_0 : checkExtParaRefsTo DkLaw.D.A20220118429.law extRefs_A20220118429_0 = expectedExtFaults_A20220118429_0 := by decide +kernel

end DkLaw.C.B20220084805
