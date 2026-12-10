import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20140111505
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260064429", "77", 7⟩, ⟨"§ 5, stk. 2", "A20260064429", "77", 7⟩, ⟨"§ 6, stk. 1", "A20260064429", "77", 5⟩, ⟨"§ 6, stk. 1", "A20260064429", "77", 6⟩, ⟨"§ 6, stk. 2", "A20260064429", "77", 5⟩, ⟨"§ 6, stk. 2", "A20260064429", "77", 6⟩, ⟨"§ 7, stk. 1", "A20260064429", "77", 3⟩, ⟨"§ 7, stk. 1", "A20260064429", "77", 4⟩, ⟨"§ 7, stk. 2", "A20260064429", "77", 3⟩, ⟨"§ 7, stk. 2", "A20260064429", "77", 4⟩, ⟨"§ 8, stk. 1", "A20260064429", "77", 2⟩, ⟨"§ 8, stk. 2", "A20260064429", "77", 2⟩, ⟨"§ 9, stk. 1", "A20260064429", "77", 1⟩, ⟨"§ 9, stk. 2", "A20260064429", "77", 1⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20140111505
