import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.A20240160230
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 3", "A20250033129", "5", 0⟩, ⟨"§ 3", "A20250033129", "10", 1⟩, ⟨"§ 3", "A20250033129", "139 c", 4⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.A20240160230
