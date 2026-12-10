import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20250166805
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20170012629", "7", 0⟩, ⟨"§ 3, stk. 2", "A20170012629", "7", 2⟩, ⟨"§ 4, stk. 2", "A20170012629", "11", 0⟩, ⟨"§ 4, stk. 3", "A20170012629", "11", 0⟩, ⟨"§ 4, stk. 4", "A20170012629", "7", 2⟩, ⟨"§ 5, stk. 1", "A20170012629", "19", 0⟩, ⟨"§ 5, stk. 2", "A20170012629", "19", 0⟩, ⟨"§ 5, stk. 2", "A20170012629", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "8", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20250166805
