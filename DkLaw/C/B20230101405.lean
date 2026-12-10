import DkLaw.Basic
import DkLaw.D.A20210028530

namespace DkLaw.C.B20230101405
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210028530", "2", 5⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

end DkLaw.C.B20230101405
