import DkLaw.Basic
import DkLaw.D.A20210115630

namespace DkLaw.C.B20240059205
open DkLaw

def extRefs_A20210115630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210115630", "12", 0⟩]
def expectedExtFaults_A20210115630_0 : List ParaFault := []
theorem ext_verified_A20210115630_0 : checkExtParaRefsTo DkLaw.D.A20210115630.law extRefs_A20210115630_0 = expectedExtFaults_A20210115630_0 := by decide +kernel

end DkLaw.C.B20240059205
