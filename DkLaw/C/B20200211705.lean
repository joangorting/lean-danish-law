import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20200211705
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 2", "A20210079429", "8", 1⟩, ⟨"§ 2", "A20210079429", "8", 2⟩, ⟨"§ 2", "A20210079429", "8", 3⟩, ⟨"§ 3", "A20210079429", "22", 0⟩, ⟨"§ 3", "A20210079429", "22", 1⟩, ⟨"§ 3", "A20210079429", "22", 2⟩, ⟨"§ 6", "A20210079429", "38 b", 1⟩, ⟨"§ 9, stk. 3", "A20210079429", "6", 0⟩, ⟨"§ 11", "A20210079429", "36", 0⟩, ⟨"§ 11", "A20210079429", "38", 0⟩, ⟨"§ 11", "A20210079429", "38 a", 0⟩, ⟨"§ 11", "A20210079429", "38 c", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20200211705
