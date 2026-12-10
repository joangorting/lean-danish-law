import DkLaw.Basic
import DkLaw.D.A20260025729

namespace DkLaw.C.B20180023905
open DkLaw

def extRefs_A20260025729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260025729", "4", 0⟩, ⟨"§ 5, stk. 3", "A20260025729", "4", 0⟩, ⟨"§ 34, stk. 3", "A20260025729", "24", 0⟩, ⟨"§ 35, stk. 3", "A20260025729", "24", 0⟩, ⟨"§ 38, stk. 1", "A20260025729", "4", 0⟩]
def expectedExtFaults_A20260025729_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20260025729 § 4", "repealed_para"⟩, ⟨"§ 5, stk. 3", "A20260025729 § 4", "repealed_para"⟩, ⟨"§ 38, stk. 1", "A20260025729 § 4", "repealed_para"⟩]
theorem ext_verified_A20260025729_0 : checkExtParaRefsTo DkLaw.D.A20260025729.law extRefs_A20260025729_0 = expectedExtFaults_A20260025729_0 := by decide +kernel

end DkLaw.C.B20180023905
