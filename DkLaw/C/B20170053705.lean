import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20170053705
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240014729", "2", 2⟩, ⟨"§ 2", "A20240014729", "20", 1⟩, ⟨"§ 2", "A20240014729", "6", 1⟩, ⟨"§ 18", "A20240014729", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20170053705
