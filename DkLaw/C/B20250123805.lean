import DkLaw.Basic
import DkLaw.D.A20240062130

namespace DkLaw.C.B20250123805
open DkLaw

def extRefs_A20240062130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240062130", "3", 2⟩]
def expectedExtFaults_A20240062130_0 : List ParaFault := []
theorem ext_verified_A20240062130_0 : checkExtParaRefsTo DkLaw.D.A20240062130.law extRefs_A20240062130_0 = expectedExtFaults_A20240062130_0 := by decide +kernel

end DkLaw.C.B20250123805
