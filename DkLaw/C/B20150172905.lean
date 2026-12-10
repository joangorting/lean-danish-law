import DkLaw.Basic
import DkLaw.D.A20230069229

namespace DkLaw.C.B20150172905
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230069229", "31 a", 0⟩, ⟨"§ 2, stk. 1", "A20230069229", "31", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20230069229 § 31 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20230069229 § 31", "missing_para"⟩]
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

end DkLaw.C.B20150172905
