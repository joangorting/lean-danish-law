import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240049705
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260084229", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240049705
