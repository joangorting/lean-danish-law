import DkLaw.Basic
import DkLaw.D.A20260066929

namespace DkLaw.C.B20180076605
open DkLaw

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066929", "25 e", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.B20180076605
