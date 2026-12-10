import DkLaw.Basic
import DkLaw.D.A20260062929

namespace DkLaw.C.B20190138005
open DkLaw

def extRefs_A20260062929_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260062929", "3", 2⟩, ⟨"§ 34", "A20260062929", "29", 0⟩, ⟨"§ 34", "A20260062929", "24", 2⟩]
def expectedExtFaults_A20260062929_0 : List ParaFault := []
theorem ext_verified_A20260062929_0 : checkExtParaRefsTo DkLaw.D.A20260062929.law extRefs_A20260062929_0 = expectedExtFaults_A20260062929_0 := by decide +kernel

end DkLaw.C.B20190138005
