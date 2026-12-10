import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20160040305
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260020729", "143", 3⟩, ⟨"Indledning (hjemmel)", "A20260020729", "142 b", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20160040305
