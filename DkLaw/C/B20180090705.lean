import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20180090705
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260064129", "192", 0⟩, ⟨"§ 6, stk. 2", "A20260064129", "107", 0⟩, ⟨"§ 6, stk. 2", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 6, stk. 2", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20180090705
