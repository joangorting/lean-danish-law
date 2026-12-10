import DkLaw.Basic
import DkLaw.D.A20230069129

namespace DkLaw.C.B20160086905
open DkLaw

def extRefs_A20230069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069129", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20230069129", "50", 2⟩]
def expectedExtFaults_A20230069129_0 : List ParaFault := []
theorem ext_verified_A20230069129_0 : checkExtParaRefsTo DkLaw.D.A20230069129.law extRefs_A20230069129_0 = expectedExtFaults_A20230069129_0 := by decide +kernel

end DkLaw.C.B20160086905
