import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20170053805
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240014729", "20", 1⟩, ⟨"§ 1, stk. 6", "A20240014729", "2", 2⟩, ⟨"§ 2", "A20240014729", "6", 1⟩, ⟨"§ 2", "A20240014729", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20240014729", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20170053805
