import DkLaw.Basic
import DkLaw.D.A20260068029

namespace DkLaw.C.B20230059005
open DkLaw

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260068029", "48", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20230059005
