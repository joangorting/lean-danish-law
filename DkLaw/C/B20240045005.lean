import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240045005
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2", "A20260084229", "45 f", 2⟩, ⟨"§ 4, stk. 1", "A20260084229", "45 f", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45 f", 4⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240045005
