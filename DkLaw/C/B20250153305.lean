import DkLaw.Basic
import DkLaw.D.B20250153205

namespace DkLaw.C.B20250153305
open DkLaw

def extRefs_B20250153205_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "B20250153205", "2", 4⟩]
def expectedExtFaults_B20250153205_0 : List ParaFault := []
theorem ext_verified_B20250153205_0 : checkExtParaRefsTo DkLaw.D.B20250153205.law extRefs_B20250153205_0 = expectedExtFaults_B20250153205_0 := by decide +kernel

end DkLaw.C.B20250153305
