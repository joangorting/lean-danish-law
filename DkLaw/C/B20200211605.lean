import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20200211605
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210079429", "19", 2⟩, ⟨"§ 2, stk. 2", "A20210079429", "34", 2⟩, ⟨"§ 2, stk. 4", "A20210079429", "6", 1⟩, ⟨"§ 2, stk. 5", "A20210079429", "96", 0⟩, ⟨"§ 2, stk. 5", "A20210079429", "97", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20210079429", "28 a", 6⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20200211605
