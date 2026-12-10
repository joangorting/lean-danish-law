import DkLaw.Basic
import DkLaw.D.A20240116229

namespace DkLaw.C.B20220113305
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 2", "A20240116229", "216", 0⟩, ⟨"§ 3, stk. 1", "A20240116229", "199", 1⟩, ⟨"Indledning (hjemmel)", "A20240116229", "202", 2⟩, ⟨"Indledning (hjemmel)", "A20240116229", "216", 7⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

end DkLaw.C.B20220113305
