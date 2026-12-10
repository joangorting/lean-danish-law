import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20000029105
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "100", 0⟩, ⟨"§ 3, stk. 2", "A20260054429", "100", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260054429 § 100", "repealed_para"⟩, ⟨"§ 3, stk. 2", "A20260054429 § 100", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20000029105
