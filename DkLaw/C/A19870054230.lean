import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.A19870054230
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260097629", "19", 3⟩, ⟨"§ 3, stk. 3", "A20260097629", "4 a", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 3, stk. 3", "A20260097629 § 4 a", "missing_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A19870054230
