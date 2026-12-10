import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20120013105
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "50 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20120013105
