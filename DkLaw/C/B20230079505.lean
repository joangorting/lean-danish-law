import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20230079505
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20170012629", "31", 1⟩, ⟨"§ 6, stk. 3", "A20170012629", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20170012629", "6", 3⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20230079505
