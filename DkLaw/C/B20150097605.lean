import DkLaw.Basic
import DkLaw.D.A20210134729

namespace DkLaw.C.B20150097605
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210134729", "98", 2⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

end DkLaw.C.B20150097605
