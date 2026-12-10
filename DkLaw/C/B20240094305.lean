import DkLaw.Basic
import DkLaw.D.A20210051029

namespace DkLaw.C.B20240094305
open DkLaw

def extRefs_A20210051029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210051029", "56", 0⟩]
def expectedExtFaults_A20210051029_0 : List ParaFault := []
theorem ext_verified_A20210051029_0 : checkExtParaRefsTo DkLaw.D.A20210051029.law extRefs_A20210051029_0 = expectedExtFaults_A20210051029_0 := by decide +kernel

end DkLaw.C.B20240094305
