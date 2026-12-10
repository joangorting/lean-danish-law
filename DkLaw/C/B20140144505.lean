import DkLaw.Basic
import DkLaw.D.A20110063529

namespace DkLaw.C.B20140144505
open DkLaw

def extRefs_A20110063529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20110063529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1", 3⟩]
def expectedExtFaults_A20110063529_0 : List ParaFault := []
theorem ext_verified_A20110063529_0 : checkExtParaRefsTo DkLaw.D.A20110063529.law extRefs_A20110063529_0 = expectedExtFaults_A20110063529_0 := by decide +kernel

end DkLaw.C.B20140144505
