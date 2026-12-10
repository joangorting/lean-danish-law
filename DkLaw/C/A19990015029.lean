import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.A19990015029
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20250150029", "7 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 5, stk. 6", "A20250150029 § 7 a", "repealed_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A19990015029
