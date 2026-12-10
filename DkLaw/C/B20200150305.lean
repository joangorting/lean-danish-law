import DkLaw.Basic
import DkLaw.D.A20260042029

namespace DkLaw.C.B20200150305
open DkLaw

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042029", "40 a", 3⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

end DkLaw.C.B20200150305
