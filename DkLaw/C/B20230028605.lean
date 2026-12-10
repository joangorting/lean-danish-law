import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20230028605
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 2", "A20240014729", "9", 1⟩, ⟨"§ 2", "A20240014729", "12", 0⟩, ⟨"§ 2", "A20240014729", "6", 1⟩, ⟨"§ 7", "A20240014729", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "19 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "58 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20230028605
