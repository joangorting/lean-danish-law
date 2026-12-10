import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20240079605
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240014729", "2", 1⟩, ⟨"§ 2", "A20240014729", "5", 2⟩, ⟨"§ 2", "A20240014729", "9", 1⟩, ⟨"§ 2", "A20240014729", "5", 1⟩, ⟨"§ 8, stk. 3", "A20240014729", "62", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20240079605
