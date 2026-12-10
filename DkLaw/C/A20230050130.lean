import DkLaw.Basic
import DkLaw.D.A20230021430

namespace DkLaw.C.A20230050130
open DkLaw

def extRefs_A20230021430_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20230021430", "6", 0⟩, ⟨"§ 16, stk. 2", "A20230021430", "19", 0⟩]
def expectedExtFaults_A20230021430_0 : List ParaFault := [⟨"§ 16, stk. 2", "A20230021430 § 19", "missing_para"⟩]
theorem ext_verified_A20230021430_0 : checkExtParaRefsTo DkLaw.D.A20230021430.law extRefs_A20230021430_0 = expectedExtFaults_A20230021430_0 := by decide +kernel

end DkLaw.C.A20230050130
