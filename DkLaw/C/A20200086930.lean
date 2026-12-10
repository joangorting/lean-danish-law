import DkLaw.Basic
import DkLaw.D.A20260068029

namespace DkLaw.C.A20200086930
open DkLaw

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3", "A20260068029", "5", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20200086930
