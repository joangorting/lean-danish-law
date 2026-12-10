import DkLaw.Basic
import DkLaw.D.A20130092729

namespace DkLaw.C.B20160163005
open DkLaw

def extRefs_A20130092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130092729", "9", 0⟩, ⟨"§ 1, stk. 3", "A20130092729", "1", 2⟩, ⟨"§ 3", "A20130092729", "12", 0⟩]
def expectedExtFaults_A20130092729_0 : List ParaFault := []
theorem ext_verified_A20130092729_0 : checkExtParaRefsTo DkLaw.D.A20130092729.law extRefs_A20130092729_0 = expectedExtFaults_A20130092729_0 := by decide +kernel

end DkLaw.C.B20160163005
