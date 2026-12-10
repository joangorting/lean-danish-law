import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20160139005
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20260097629", "23 a", 4⟩, ⟨"§ 4, stk. 4", "A20260097629", "23 a", 5⟩, ⟨"§ 4, stk. 5", "A20260097629", "26", 0⟩, ⟨"§ 7, stk. 4", "A20260097629", "23 a", 0⟩, ⟨"§ 7, stk. 4", "A20260097629", "26", 0⟩, ⟨"§ 7, stk. 5", "A20260097629", "26", 0⟩, ⟨"§ 9, stk. 2", "A20260097629", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "27 b", 6⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20160139005
