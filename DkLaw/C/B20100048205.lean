import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20100048205
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20210079429", "16", 1⟩, ⟨"§ 2, stk. 1", "A20210079429", "14", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "26", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "27", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "28", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "37", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "38", 0⟩, ⟨"§ 2, stk. 1", "A20210079429", "38 a", 0⟩, ⟨"§ 6, stk. 1", "A20210079429", "15", 0⟩, ⟨"§ 7, stk. 1", "A20210079429", "67", 0⟩, ⟨"§ 8", "A20210079429", "15", 1⟩, ⟨"§ 9", "A20210079429", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20100048205
