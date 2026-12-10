import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260054429

namespace DkLaw.C.A20170009429
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "8", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260054429 § 8", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20170009429
