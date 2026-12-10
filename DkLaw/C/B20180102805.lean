import DkLaw.Basic
import DkLaw.D.A20170128729

namespace DkLaw.C.B20180102805
open DkLaw

def extRefs_A20170128729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170128729", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20170128729", "5", 2⟩]
def expectedExtFaults_A20170128729_0 : List ParaFault := []
theorem ext_verified_A20170128729_0 : checkExtParaRefsTo DkLaw.D.A20170128729.law extRefs_A20170128729_0 = expectedExtFaults_A20170128729_0 := by decide +kernel

end DkLaw.C.B20180102805
