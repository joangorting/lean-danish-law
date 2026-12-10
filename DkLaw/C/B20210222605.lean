import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20250129429

namespace DkLaw.C.B20210222605
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20170041030", "27", 0⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "79 c", 3⟩, ⟨"§ 1, stk. 1", "A20250129429", "79 c", 1⟩, ⟨"§ 1, stk. 2", "A20250129429", "79 c", 1⟩, ⟨"§ 2, stk. 1", "A20250129429", "79 c", 1⟩, ⟨"§ 3, stk. 1", "A20250129429", "79 c", 1⟩, ⟨"§ 5, stk. 1", "A20250129429", "79 c", 1⟩, ⟨"§ 6, stk. 1", "A20250129429", "79 c", 1⟩, ⟨"§ 8, stk. 1", "A20250129429", "79 c", 5⟩, ⟨"§ 8, stk. 2", "A20250129429", "79 c", 5⟩, ⟨"§ 8, stk. 4", "A20250129429", "79 c", 5⟩, ⟨"§ 9, stk. 1", "A20250129429", "79 c", 5⟩, ⟨"§ 9, stk. 2", "A20250129429", "79 c", 1⟩, ⟨"§ 10, stk. 1", "A20250129429", "79 c", 6⟩, ⟨"§ 10, stk. 2", "A20250129429", "79 c", 7⟩, ⟨"Indledning (hjemmel)", "A20250129429", "79 c", 8⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20210222605
