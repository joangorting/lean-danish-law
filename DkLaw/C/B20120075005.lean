import DkLaw.Basic
import DkLaw.D.A20260036629

namespace DkLaw.C.B20120075005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 8", "A20260036629", "3", 3⟩, ⟨"§ 9, stk. 1", "A20260036629", "3", 1⟩, ⟨"§ 9, stk. 1", "A20260036629", "6", 2⟩, ⟨"§ 9, stk. 1", "A20260036629", "7", 2⟩, ⟨"§ 9, stk. 2", "A20260036629", "3", 3⟩, ⟨"§ 9, stk. 3", "A20260036629", "1", 5⟩, ⟨"§ 10", "A20260036629", "16", 8⟩, ⟨"§ 11, stk. 1", "A20260036629", "1", 6⟩, ⟨"§ 11, stk. 2", "A20260036629", "55", 0⟩, ⟨"Indledning (hjemmel)", "A20260036629", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "55", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

end DkLaw.C.B20120075005
