import DkLaw.Basic
import DkLaw.D.A20260070029

namespace DkLaw.C.B20160109405
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260070029", "11 b", 3⟩, ⟨"§ 2, stk. 2", "A20260070029", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "11 b", 8⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20160109405
