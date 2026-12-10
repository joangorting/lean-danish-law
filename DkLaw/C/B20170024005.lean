import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20170024005
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "19", 0⟩, ⟨"§ 5, stk. 2", "A20260084229", "19", 0⟩, ⟨"§ 8, stk. 3", "A20260084229", "19", 0⟩, ⟨"§ 21, stk. 1", "A20260084229", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20170024005
