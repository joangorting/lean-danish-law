import DkLaw.Basic
import DkLaw.D.A20240006329

namespace DkLaw.C.B20130055605
open DkLaw

def extRefs_A20240006329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006329", "18", 1⟩]
def expectedExtFaults_A20240006329_0 : List ParaFault := []
theorem ext_verified_A20240006329_0 : checkExtParaRefsTo DkLaw.D.A20240006329.law extRefs_A20240006329_0 = expectedExtFaults_A20240006329_0 := by decide +kernel

end DkLaw.C.B20130055605
