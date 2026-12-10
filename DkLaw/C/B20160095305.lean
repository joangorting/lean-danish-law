import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20160095305
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240014729", "48 a", 0⟩, ⟨"§ 2, stk. 3", "A20240014729", "48 a", 2⟩, ⟨"§ 2, stk. 3", "A20240014729", "48 a", 3⟩, ⟨"§ 2, stk. 3", "A20240014729", "48 a", 4⟩, ⟨"§ 2, stk. 3", "A20240014729", "48 a", 5⟩, ⟨"§ 6", "A20240014729", "58 a", 2⟩, ⟨"§ 7, stk. 2", "A20240014729", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "58 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20160095305
