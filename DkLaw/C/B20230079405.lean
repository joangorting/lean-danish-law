import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20230079405
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20170012629", "18", 3⟩, ⟨"§ 2, stk. 2", "A20170012629", "18", 3⟩, ⟨"§ 2, stk. 2", "A20170012629", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20170012629", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20170012629", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20170012629", "18", 4⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20230079405
