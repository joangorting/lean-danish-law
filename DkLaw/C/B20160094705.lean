import DkLaw.Basic
import DkLaw.D.A20230069129

namespace DkLaw.C.B20160094705
open DkLaw

def extRefs_A20230069129_0 : List ExtParaRef := [⟨"§ 1", "A20230069129", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20230069129", "38", 2⟩]
def expectedExtFaults_A20230069129_0 : List ParaFault := []
theorem ext_verified_A20230069129_0 : checkExtParaRefsTo DkLaw.D.A20230069129.law extRefs_A20230069129_0 = expectedExtFaults_A20230069129_0 := by decide +kernel

end DkLaw.C.B20160094705
