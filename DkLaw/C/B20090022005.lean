import DkLaw.Basic
import DkLaw.D.A20050053030

namespace DkLaw.C.B20090022005
open DkLaw

def extRefs_A20050053030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050053030", "21", 0⟩]
def expectedExtFaults_A20050053030_0 : List ParaFault := []
theorem ext_verified_A20050053030_0 : checkExtParaRefsTo DkLaw.D.A20050053030.law extRefs_A20050053030_0 = expectedExtFaults_A20050053030_0 := by decide +kernel

end DkLaw.C.B20090022005
