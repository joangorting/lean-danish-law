import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20130041705
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "29", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 8⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20130041705
