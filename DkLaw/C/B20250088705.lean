import DkLaw.Basic
import DkLaw.D.A20190093529

namespace DkLaw.C.B20250088705
open DkLaw

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190093529", "7", 4⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := []
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

end DkLaw.C.B20250088705
