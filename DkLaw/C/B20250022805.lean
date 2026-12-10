import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20250022805
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170012629", "25", 1⟩, ⟨"§ 5, stk. 2", "A20170012629", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20170012629", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20170012629", "22", 5⟩, ⟨"Indledning (hjemmel)", "A20170012629", "25", 4⟩, ⟨"Indledning (hjemmel)", "A20170012629", "25", 6⟩, ⟨"Indledning (hjemmel)", "A20170012629", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "35", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20250022805
