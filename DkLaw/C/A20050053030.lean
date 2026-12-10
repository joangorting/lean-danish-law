import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20050053030
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "6", 0⟩, ⟨"§ 5, stk. 1", "A20250129429", "12", 0⟩, ⟨"§ 5, stk. 1", "A20250129429", "28", 0⟩, ⟨"§ 5, stk. 1", "A20250129429", "30", 0⟩, ⟨"§ 5, stk. 1", "A20250129429", "32", 0⟩, ⟨"§ 7", "A20250129429", "13", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20250129429 § 28", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20250129429 § 30", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20250129429 § 32", "repealed_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20050053030
