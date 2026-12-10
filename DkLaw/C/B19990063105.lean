import DkLaw.Basic
import DkLaw.D.A20230054229

namespace DkLaw.C.B19990063105
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230054229", "3", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20230054229 § 3", "repealed_para"⟩]
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

end DkLaw.C.B19990063105
