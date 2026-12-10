import DkLaw.Basic
import DkLaw.D.A20240123029

namespace DkLaw.C.B20120013305
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240123029", "22", 3⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

end DkLaw.C.B20120013305
