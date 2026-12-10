import DkLaw.Basic
import DkLaw.D.A20200135329

namespace DkLaw.C.B20260079605
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200135329", "9 e", 3⟩, ⟨"§ 2", "A20200135329", "2", 0⟩, ⟨"§ 2", "A20200135329", "9 e", 3⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20200135329 § 9 e", "missing_para"⟩, ⟨"§ 2", "A20200135329 § 9 e", "missing_para"⟩]
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

end DkLaw.C.B20260079605
