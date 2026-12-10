import DkLaw.Basic
import DkLaw.D.A20180069530

namespace DkLaw.C.B20210095905
open DkLaw

def extRefs_A20180069530_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20180069530", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20180069530", "10", 4⟩]
def expectedExtFaults_A20180069530_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20180069530 § 10, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20180069530_0 : checkExtParaRefsTo DkLaw.D.A20180069530.law extRefs_A20180069530_0 = expectedExtFaults_A20180069530_0 := by decide +kernel

end DkLaw.C.B20210095905
