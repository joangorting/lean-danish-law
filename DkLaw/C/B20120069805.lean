import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B20120069805
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20210173629", "1", 1⟩, ⟨"§ 5, stk. 7", "A20210173629", "2 a", 2⟩, ⟨"§ 6, stk. 6", "A20210173629", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20210173629", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20210173629", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20210173629", "10", 3⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20120069805
