import DkLaw.Basic
import DkLaw.D.A20230000429

namespace DkLaw.C.B20240083105
open DkLaw

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230000429", "21", 0⟩, ⟨"§ 1, stk. 1", "A20230000429", "25", 0⟩, ⟨"§ 1, stk. 3", "A20230000429", "25", 0⟩, ⟨"§ 1, stk. 3", "A20230000429", "15", 4⟩, ⟨"§ 1, stk. 4", "A20230000429", "17", 7⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := []
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

end DkLaw.C.B20240083105
