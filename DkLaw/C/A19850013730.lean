import DkLaw.Basic
import DkLaw.D.A20240046029

namespace DkLaw.C.A19850013730
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1", "A20240046029", "1", 0⟩, ⟨"§ 2, stk. 2", "A20240046029", "26", 0⟩, ⟨"§ 2, stk. 5", "A20240046029", "22", 2⟩, ⟨"§ 4, stk. 2", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 2, stk. 2", "A20240046029 § 26", "repealed_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A19850013730
