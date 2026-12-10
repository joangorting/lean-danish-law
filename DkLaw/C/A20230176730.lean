import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250129429

namespace DkLaw.C.A20230176730
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 11, stk. 3", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250129429", "79", 1⟩, ⟨"§ 6, stk. 3", "A20250129429", "79", 3⟩, ⟨"§ 6, stk. 3", "A20250129429", "79", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20230176730
