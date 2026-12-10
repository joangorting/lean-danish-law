import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.A19770023030
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260097629", "15", 4⟩, ⟨"§ 4, stk. 1", "A20260097629", "4", 1⟩, ⟨"§ 5, stk. 1", "A20260097629", "26", 0⟩, ⟨"§ 9", "A20260097629", "38", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20260097629 § 4", "repealed_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A19770023030
