import DkLaw.Basic
import DkLaw.D.A20210168929

namespace DkLaw.C.B20220007805
open DkLaw

def extRefs_A20210168929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210168929", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 4⟩]
def expectedExtFaults_A20210168929_0 : List ParaFault := []
theorem ext_verified_A20210168929_0 : checkExtParaRefsTo DkLaw.D.A20210168929.law extRefs_A20210168929_0 = expectedExtFaults_A20210168929_0 := by decide +kernel

end DkLaw.C.B20220007805
