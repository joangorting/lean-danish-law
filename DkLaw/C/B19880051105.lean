import DkLaw.Basic
import DkLaw.D.A20190009029

namespace DkLaw.C.B19880051105
open DkLaw

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"§ 1", "A20190009029", "14", 0⟩, ⟨"§ 2, stk. 2", "A20190009029", "11", 0⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := [⟨"§ 1", "A20190009029 § 14", "repealed_para"⟩]
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

end DkLaw.C.B19880051105
