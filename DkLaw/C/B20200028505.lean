import DkLaw.Basic
import DkLaw.D.A20260070029

namespace DkLaw.C.B20200028505
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1", "A20260070029", "7 a", 0⟩, ⟨"§ 1", "A20260070029", "21 a", 0⟩, ⟨"§ 1", "A20260070029", "21 b", 0⟩, ⟨"§ 3, stk. 1", "A20260070029", "7 a", 0⟩, ⟨"§ 6", "A20260070029", "5 b", 2⟩, ⟨"§ 7", "A20260070029", "5 b", 0⟩, ⟨"§ 7", "A20260070029", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260070029", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "40 b", 0⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20200028505
