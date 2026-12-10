import DkLaw.Basic
import DkLaw.D.A20260066929

namespace DkLaw.C.B20240175405
open DkLaw

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066929", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25 b", 5⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.B20240175405
