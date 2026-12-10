import DkLaw.Basic
import DkLaw.D.A20240145130

namespace DkLaw.C.B20240149805
open DkLaw

def extRefs_A20240145130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240145130", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240145130", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20240145130", "11", 0⟩]
def expectedExtFaults_A20240145130_0 : List ParaFault := []
theorem ext_verified_A20240145130_0 : checkExtParaRefsTo DkLaw.D.A20240145130.law extRefs_A20240145130_0 = expectedExtFaults_A20240145130_0 := by decide +kernel

end DkLaw.C.B20240149805
