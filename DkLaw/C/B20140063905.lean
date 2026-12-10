import DkLaw.Basic
import DkLaw.D.A20060156330

namespace DkLaw.C.B20140063905
open DkLaw

def extRefs_A20060156330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060156330", "9", 2⟩]
def expectedExtFaults_A20060156330_0 : List ParaFault := []
theorem ext_verified_A20060156330_0 : checkExtParaRefsTo DkLaw.D.A20060156330.law extRefs_A20060156330_0 = expectedExtFaults_A20060156330_0 := by decide +kernel

end DkLaw.C.B20140063905
