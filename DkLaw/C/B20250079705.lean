import DkLaw.Basic
import DkLaw.D.A20260070029

namespace DkLaw.C.B20250079705
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260070029", "5", 1⟩, ⟨"§ 1, stk. 2", "A20260070029", "5", 11⟩, ⟨"§ 5, stk. 1", "A20260070029", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "5", 3⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20250079705
