import DkLaw.Basic
import DkLaw.D.A20230105129

namespace DkLaw.C.B20080098705
open DkLaw

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 1", "A20230105129", "11", 0⟩, ⟨"§ 1", "A20230105129", "18", 0⟩, ⟨"§ 1", "A20230105129", "19", 0⟩, ⟨"§ 2", "A20230105129", "11", 0⟩, ⟨"§ 2", "A20230105129", "18", 0⟩, ⟨"§ 2", "A20230105129", "19", 0⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

end DkLaw.C.B20080098705
