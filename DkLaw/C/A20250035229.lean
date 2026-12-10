import DkLaw.Basic
import DkLaw.D.A20210180729
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250035229
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 16 a", "A20210180729", "81", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 21, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250035229
