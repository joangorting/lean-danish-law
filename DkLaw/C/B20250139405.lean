import DkLaw.Basic
import DkLaw.D.A20240145230

namespace DkLaw.C.B20250139405
open DkLaw

def extRefs_A20240145230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240145230", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240145230", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240145230", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20240145230", "14", 3⟩]
def expectedExtFaults_A20240145230_0 : List ParaFault := []
theorem ext_verified_A20240145230_0 : checkExtParaRefsTo DkLaw.D.A20240145230.law extRefs_A20240145230_0 = expectedExtFaults_A20240145230_0 := by decide +kernel

end DkLaw.C.B20250139405
