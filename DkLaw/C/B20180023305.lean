import DkLaw.Basic
import DkLaw.D.A20250104629

namespace DkLaw.C.B20180023305
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 1", "A20250104629", "26 b", 0⟩, ⟨"§ 2, stk. 1", "A20250104629", "2", 0⟩, ⟨"§ 4, stk. 1", "A20250104629", "2", 0⟩, ⟨"§ 6, stk. 1", "A20250104629", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250104629", "21 f", 3⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

end DkLaw.C.B20180023305
