import DkLaw.Basic
import DkLaw.D.A20240046029

namespace DkLaw.C.A20080046430
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 4", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A20080046430
