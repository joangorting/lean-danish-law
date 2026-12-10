import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20240008505
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2", "A20250033129", "139 c", 4⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20240008505
