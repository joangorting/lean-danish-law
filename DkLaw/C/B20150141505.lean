import DkLaw.Basic
import DkLaw.D.A20210180729

namespace DkLaw.C.B20150141505
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210180729", "96", 4⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

end DkLaw.C.B20150141505
