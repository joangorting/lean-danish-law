import DkLaw.Basic
import DkLaw.D.A20180069530

namespace DkLaw.C.B20180096605
open DkLaw

def extRefs_A20180069530_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20180069530", "19", 1⟩, ⟨"§ 14, stk. 2", "A20180069530", "7", 1⟩, ⟨"§ 14, stk. 2", "A20180069530", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20180069530", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20180069530", "8", 2⟩]
def expectedExtFaults_A20180069530_0 : List ParaFault := []
theorem ext_verified_A20180069530_0 : checkExtParaRefsTo DkLaw.D.A20180069530.law extRefs_A20180069530_0 = expectedExtFaults_A20180069530_0 := by decide +kernel

end DkLaw.C.B20180096605
