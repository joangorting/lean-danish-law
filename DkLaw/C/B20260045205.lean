import DkLaw.Basic
import DkLaw.D.A20210028530

namespace DkLaw.C.B20260045205
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20210028530", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20210028530", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20210028530", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20210028530", "51", 2⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

end DkLaw.C.B20260045205
