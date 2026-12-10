import DkLaw.Basic
import DkLaw.D.A20240015229

namespace DkLaw.C.B20260110705
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240015229", "35", 8⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20260110705
