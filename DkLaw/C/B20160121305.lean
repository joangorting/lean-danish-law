import DkLaw.Basic
import DkLaw.D.A20170003229

namespace DkLaw.C.B20160121305
open DkLaw

def extRefs_A20170003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170003229", "8 b", 1⟩]
def expectedExtFaults_A20170003229_0 : List ParaFault := []
theorem ext_verified_A20170003229_0 : checkExtParaRefsTo DkLaw.D.A20170003229.law extRefs_A20170003229_0 = expectedExtFaults_A20170003229_0 := by decide +kernel

end DkLaw.C.B20160121305
