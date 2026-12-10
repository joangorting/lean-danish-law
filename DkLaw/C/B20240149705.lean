import DkLaw.Basic
import DkLaw.D.A20240145030

namespace DkLaw.C.B20240149705
open DkLaw

def extRefs_A20240145030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240145030", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20240145030", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20240145030", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240145030", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20240145030", "13", 0⟩]
def expectedExtFaults_A20240145030_0 : List ParaFault := []
theorem ext_verified_A20240145030_0 : checkExtParaRefsTo DkLaw.D.A20240145030.law extRefs_A20240145030_0 = expectedExtFaults_A20240145030_0 := by decide +kernel

end DkLaw.C.B20240149705
