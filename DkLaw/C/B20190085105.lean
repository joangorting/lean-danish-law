import DkLaw.Basic
import DkLaw.D.A20260020629

namespace DkLaw.C.B20190085105
open DkLaw

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 1", "A20260020629", "25 b", 0⟩, ⟨"§ 1", "A20260020629", "7", 1⟩, ⟨"§ 1", "A20260020629", "7", 2⟩, ⟨"§ 1", "A20260020629", "8", 6⟩, ⟨"§ 2, stk. 1", "A20260020629", "25 b", 0⟩, ⟨"§ 3, stk. 1", "A20260020629", "33", 1⟩, ⟨"§ 3, stk. 1", "A20260020629", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20260020629", "25 b", 8⟩, ⟨"Indledning (hjemmel)", "A20260020629", "25 d", 6⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

end DkLaw.C.B20190085105
