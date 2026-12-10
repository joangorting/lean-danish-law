import DkLaw.Basic
import DkLaw.D.A20180021929

namespace DkLaw.C.B20180084005
open DkLaw

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180021929", "22", 2⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

end DkLaw.C.B20180084005
