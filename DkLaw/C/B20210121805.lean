import DkLaw.Basic
import DkLaw.D.A20180069530

namespace DkLaw.C.B20210121805
open DkLaw

def extRefs_A20180069530_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20180069530", "4", 1⟩, ⟨"§ 2, stk. 2", "A20180069530", "4", 3⟩, ⟨"§ 6, stk. 1", "A20180069530", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20180069530", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20180069530", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20180069530", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20180069530", "16", 2⟩]
def expectedExtFaults_A20180069530_0 : List ParaFault := []
theorem ext_verified_A20180069530_0 : checkExtParaRefsTo DkLaw.D.A20180069530.law extRefs_A20180069530_0 = expectedExtFaults_A20180069530_0 := by decide +kernel

end DkLaw.C.B20210121805
