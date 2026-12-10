import DkLaw.Basic
import DkLaw.D.A20260020629

namespace DkLaw.C.B20190085205
open DkLaw

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 1", "A20260020629", "25 a", 0⟩, ⟨"§ 1", "A20260020629", "7", 1⟩, ⟨"§ 1", "A20260020629", "7", 2⟩, ⟨"§ 1", "A20260020629", "8", 6⟩, ⟨"§ 2, stk. 1", "A20260020629", "33", 1⟩, ⟨"§ 2, stk. 1", "A20260020629", "35", 0⟩, ⟨"§ 5, stk. 1", "A20260020629", "25 a", 0⟩, ⟨"§ 5, stk. 2", "A20260020629", "25 a", 0⟩, ⟨"§ 5, stk. 2", "A20260020629", "25 a", 4⟩, ⟨"§ 5, stk. 2", "A20260020629", "25 a", 5⟩, ⟨"§ 5, stk. 3", "A20260020629", "25 a", 0⟩, ⟨"§ 5, stk. 3", "A20260020629", "25 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260020629", "25 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260020629", "25 c", 5⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

end DkLaw.C.B20190085205
