import DkLaw.Basic
import DkLaw.D.A20010005330

namespace DkLaw.C.B20100124005
open DkLaw

def extRefs_A20010005330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20010005330", "2", 0⟩]
def expectedExtFaults_A20010005330_0 : List ParaFault := []
theorem ext_verified_A20010005330_0 : checkExtParaRefsTo DkLaw.D.A20010005330.law extRefs_A20010005330_0 = expectedExtFaults_A20010005330_0 := by decide +kernel

end DkLaw.C.B20100124005
