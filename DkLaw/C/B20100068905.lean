import DkLaw.Basic
import DkLaw.D.A20260044029

namespace DkLaw.C.B20100068905
open DkLaw

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "38", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20100068905
