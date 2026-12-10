import DkLaw.Basic
import DkLaw.D.A20240046029

namespace DkLaw.C.B19940051505
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240046029", "73", 7⟩, ⟨"§ 5, stk. 1", "A20240046029", "46", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20240046029 § 73", "repealed_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.B19940051505
