import DkLaw.Basic
import DkLaw.D.A20250154029

namespace DkLaw.C.B20240086005
open DkLaw

def extRefs_A20250154029_0 : List ExtParaRef := [⟨"§ 21, stk. 6", "A20250154029", "18", 2⟩]
def expectedExtFaults_A20250154029_0 : List ParaFault := []
theorem ext_verified_A20250154029_0 : checkExtParaRefsTo DkLaw.D.A20250154029.law extRefs_A20250154029_0 = expectedExtFaults_A20250154029_0 := by decide +kernel

end DkLaw.C.B20240086005
