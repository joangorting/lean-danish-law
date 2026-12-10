import DkLaw.Basic
import DkLaw.D.A20190078729

namespace DkLaw.C.B20200002905
open DkLaw

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20190078729", "15", 2⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

end DkLaw.C.B20200002905
