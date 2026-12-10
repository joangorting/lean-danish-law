import DkLaw.Basic
import DkLaw.D.A20240046029

namespace DkLaw.C.A19850024530
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240046029", "37", 5⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20240046029 § 37", "missing_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A19850024530
