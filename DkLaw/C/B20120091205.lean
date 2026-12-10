import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20120091205
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "2", 0⟩, ⟨"§ 1", "A20260020729", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "184", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20120091205
