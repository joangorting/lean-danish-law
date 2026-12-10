import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B19970099605
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 3", "A20260044229", "2", 0⟩, ⟨"§ 46", "A20260044229", "81", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B19970099605
