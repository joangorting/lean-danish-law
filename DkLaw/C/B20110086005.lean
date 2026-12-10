import DkLaw.Basic
import DkLaw.D.A20210032929

namespace DkLaw.C.B20110086005
open DkLaw

def extRefs_A20210032929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210032929", "3", 5⟩]
def expectedExtFaults_A20210032929_0 : List ParaFault := []
theorem ext_verified_A20210032929_0 : checkExtParaRefsTo DkLaw.D.A20210032929.law extRefs_A20210032929_0 = expectedExtFaults_A20210032929_0 := by decide +kernel

end DkLaw.C.B20110086005
