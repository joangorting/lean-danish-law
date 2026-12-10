import DkLaw.Basic
import DkLaw.D.A20260070029

namespace DkLaw.C.B20200085005
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260070029", "1", 3⟩, ⟨"§ 1, stk. 2", "A20260070029", "1", 4⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20200085005
