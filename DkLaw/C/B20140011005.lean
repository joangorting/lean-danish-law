import DkLaw.Basic
import DkLaw.D.A20250125029

namespace DkLaw.C.B20140011005
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1", "A20250125029", "55", 2⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20140011005
