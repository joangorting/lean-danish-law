import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20220057705
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240014729", "2", 2⟩, ⟨"§ 19, stk. 2", "A20240014729", "45", 2⟩, ⟨"§ 22, stk. 4", "A20240014729", "62", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "55", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "55 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20220057705
