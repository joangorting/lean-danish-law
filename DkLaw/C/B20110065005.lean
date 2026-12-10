import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20110065005
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2", "A20260084229", "80", 0⟩, ⟨"§ 2", "A20260084229", "7", 1⟩, ⟨"§ 2", "A20260084229", "7 a", 0⟩, ⟨"§ 2", "A20260084229", "110", 0⟩, ⟨"§ 3", "A20260084229", "91", 0⟩, ⟨"§ 3", "A20260084229", "101", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20110065005
