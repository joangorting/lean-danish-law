import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B20220116505
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 2", "A20230146129", "23", 8⟩, ⟨"Indledning (hjemmel)", "A20230146129", "23 b", 1⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20220116505
