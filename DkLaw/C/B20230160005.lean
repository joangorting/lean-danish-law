import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230160005
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260097629", "25 a", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "25 b", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "25 h", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "25 j", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "25 k", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "25 l", 0⟩, ⟨"§ 8, stk. 4", "A20260097629", "25 k", 0⟩, ⟨"§ 16, stk. 1", "A20260097629", "18", 0⟩, ⟨"§ 23, stk. 5", "A20260097629", "25 h", 0⟩, ⟨"§ 28, stk. 3", "A20260097629", "25 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "25 m", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230160005
