import DkLaw.Basic
import DkLaw.D.A20090028530

namespace DkLaw.C.B20100029305
open DkLaw

def extRefs_A20090028530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090028530", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20090028530", "18", 5⟩]
def expectedExtFaults_A20090028530_0 : List ParaFault := []
theorem ext_verified_A20090028530_0 : checkExtParaRefsTo DkLaw.D.A20090028530.law extRefs_A20090028530_0 = expectedExtFaults_A20090028530_0 := by decide +kernel

end DkLaw.C.B20100029305
