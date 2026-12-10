import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20250129429

namespace DkLaw.C.A20170058229
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A19530016930", "72", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20250129429", "114 g", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20170058229
