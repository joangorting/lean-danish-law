import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20210229505
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097629", "16", 0⟩, ⟨"§ 1, stk. 1", "A20260097629", "8 c", 1⟩, ⟨"§ 1, stk. 2", "A20260097629", "16", 0⟩, ⟨"§ 3, stk. 1", "A20260097629", "8 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "8 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "8 c", 3⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20210229505
