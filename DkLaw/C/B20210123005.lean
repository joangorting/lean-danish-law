import DkLaw.Basic
import DkLaw.D.A20260097529

namespace DkLaw.C.B20210123005
open DkLaw

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260097529", "13", 9⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20210123005
