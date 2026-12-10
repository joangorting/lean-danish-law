import DkLaw.Basic
import DkLaw.D.A20260030130

namespace DkLaw.C.B20260120305
open DkLaw

def extRefs_A20260030130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260030130", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260030130", "11", 2⟩]
def expectedExtFaults_A20260030130_0 : List ParaFault := []
theorem ext_verified_A20260030130_0 : checkExtParaRefsTo DkLaw.D.A20260030130.law extRefs_A20260030130_0 = expectedExtFaults_A20260030130_0 := by decide +kernel

end DkLaw.C.B20260120305
