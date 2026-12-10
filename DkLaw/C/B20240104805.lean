import DkLaw.Basic
import DkLaw.D.A20260094029

namespace DkLaw.C.B20240104805
open DkLaw

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 1", "A20260094029", "18 a", 3⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.B20240104805
