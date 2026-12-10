import DkLaw.Basic
import DkLaw.D.A20260070029

namespace DkLaw.C.B20100062005
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260070029", "9 a", 2⟩, ⟨"§ 5, stk. 2", "A20260070029", "9 d", 4⟩, ⟨"§ 6", "A20260070029", "1 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "9 e", 4⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20100062005
