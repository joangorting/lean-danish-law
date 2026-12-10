import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20220073305
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240014729", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "19 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "19 b", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "19 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "45 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20220073305
