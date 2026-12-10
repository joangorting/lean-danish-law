import DkLaw.Basic
import DkLaw.D.A20190083629

namespace DkLaw.C.B20200165905
open DkLaw

def extRefs_A20190083629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190083629", "3", 2⟩, ⟨"§ 1, stk. 1", "A20190083629", "3", 3⟩, ⟨"§ 1, stk. 3", "A20190083629", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20190083629", "3", 5⟩]
def expectedExtFaults_A20190083629_0 : List ParaFault := []
theorem ext_verified_A20190083629_0 : checkExtParaRefsTo DkLaw.D.A20190083629.law extRefs_A20190083629_0 = expectedExtFaults_A20190083629_0 := by decide +kernel

end DkLaw.C.B20200165905
