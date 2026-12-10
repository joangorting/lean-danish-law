import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20200211405
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 1", "A20210079429", "7", 1⟩, ⟨"§ 1", "A20210079429", "48", 2⟩, ⟨"§ 1", "A20210079429", "73", 0⟩, ⟨"§ 1", "A20210079429", "82", 2⟩, ⟨"§ 1", "A20210079429", "96", 3⟩, ⟨"§ 1", "A20210079429", "96", 4⟩, ⟨"§ 1", "A20210079429", "96", 5⟩, ⟨"§ 1", "A20210079429", "97", 2⟩, ⟨"§ 1", "A20210079429", "97", 3⟩, ⟨"§ 1", "A20210079429", "97", 4⟩, ⟨"§ 4, stk. 1", "A20210079429", "13", 0⟩, ⟨"§ 4, stk. 1", "A20210079429", "14", 0⟩, ⟨"§ 5, stk. 1", "A20210079429", "13", 0⟩, ⟨"§ 5, stk. 2", "A20210079429", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20200211405
