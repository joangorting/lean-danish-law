import DkLaw.Basic
import DkLaw.D.A20210006429

namespace DkLaw.C.B20170087405
open DkLaw

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210006429", "14 a", 2⟩, ⟨"§ 4, stk. 1", "A20210006429", "14 a", 2⟩, ⟨"Indledning (hjemmel)", "A20210006429", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20210006429", "14 a", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

end DkLaw.C.B20170087405
