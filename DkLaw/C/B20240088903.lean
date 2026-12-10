import DkLaw.Basic
import DkLaw.D.A20180180329

namespace DkLaw.C.B20240088903
open DkLaw

def extRefs_A20180180329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180180329", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20180180329", "2", 3⟩]
def expectedExtFaults_A20180180329_0 : List ParaFault := []
theorem ext_verified_A20180180329_0 : checkExtParaRefsTo DkLaw.D.A20180180329.law extRefs_A20180180329_0 = expectedExtFaults_A20180180329_0 := by decide +kernel

end DkLaw.C.B20240088903
