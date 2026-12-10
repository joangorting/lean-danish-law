import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20020091705
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "85 b", 0⟩, ⟨"§ 4, stk. 1", "A20260054429", "84", 2⟩, ⟨"§ 4, stk. 2", "A20260054429", "84", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260054429 § 85 b", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20020091705
