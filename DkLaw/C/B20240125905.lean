import DkLaw.Basic
import DkLaw.D.A20170001529

namespace DkLaw.C.B20240125905
open DkLaw

def extRefs_A20170001529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001529", "7", 4⟩]
def expectedExtFaults_A20170001529_0 : List ParaFault := []
theorem ext_verified_A20170001529_0 : checkExtParaRefsTo DkLaw.D.A20170001529.law extRefs_A20170001529_0 = expectedExtFaults_A20170001529_0 := by decide +kernel

end DkLaw.C.B20240125905
