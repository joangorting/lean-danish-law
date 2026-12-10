import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20110047705
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260020729", "113", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "185", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "185", 3⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20110047705
