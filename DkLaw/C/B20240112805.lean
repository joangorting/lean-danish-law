import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B20240112805
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20210173629", "7 a", 2⟩, ⟨"§ 1, stk. 3", "A20210173629", "6", 1⟩, ⟨"§ 1, stk. 4", "A20210173629", "7 a", 3⟩, ⟨"§ 2, stk. 1", "A20210173629", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20210173629", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20210173629", "7 a", 4⟩, ⟨"Indledning (hjemmel)", "A20210173629", "10", 5⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20240112805
