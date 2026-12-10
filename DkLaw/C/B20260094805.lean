import DkLaw.Basic
import DkLaw.D.A20060049730

namespace DkLaw.C.B20260094805
open DkLaw

def extRefs_A20060049730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060049730", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20060049730", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20060049730", "3", 0⟩]
def expectedExtFaults_A20060049730_0 : List ParaFault := []
theorem ext_verified_A20060049730_0 : checkExtParaRefsTo DkLaw.D.A20060049730.law extRefs_A20060049730_0 = expectedExtFaults_A20060049730_0 := by decide +kernel

end DkLaw.C.B20260094805
