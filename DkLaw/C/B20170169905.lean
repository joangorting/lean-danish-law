import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20170169905
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 2", "A20210079429", "37", 0⟩, ⟨"§ 2", "A20210079429", "38", 0⟩, ⟨"§ 2", "A20210079429", "38 a", 0⟩, ⟨"§ 3, stk. 1", "A20210079429", "14", 0⟩, ⟨"§ 3, stk. 2", "A20210079429", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20170169905
