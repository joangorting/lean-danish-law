import DkLaw.Basic
import DkLaw.D.A20260037929

namespace DkLaw.C.B20260082505
open DkLaw

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260037929", "13", 4⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

end DkLaw.C.B20260082505
