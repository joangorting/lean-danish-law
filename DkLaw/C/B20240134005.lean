import DkLaw.Basic
import DkLaw.D.A20210180729

namespace DkLaw.C.B20240134005
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210180729", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20210180729", "21", 2⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

end DkLaw.C.B20240134005
