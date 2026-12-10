import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20110118905
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260084229", "72 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "72 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "72 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20110118905
