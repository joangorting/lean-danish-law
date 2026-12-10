import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230137505
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260097629", "2 a", 1⟩, ⟨"§ 1, stk. 3", "A20260097629", "2 a", 2⟩, ⟨"§ 1, stk. 3", "A20260097629", "2 a", 3⟩, ⟨"§ 4, stk. 4", "A20260097629", "2 a", 1⟩, ⟨"§ 4, stk. 4", "A20260097629", "2 a", 2⟩, ⟨"§ 4, stk. 4", "A20260097629", "2 a", 3⟩, ⟨"§ 4, stk. 5", "A20260097629", "2 a", 1⟩, ⟨"§ 4, stk. 5", "A20260097629", "2 a", 2⟩, ⟨"§ 4, stk. 5", "A20260097629", "2 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230137505
