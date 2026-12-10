import DkLaw.Basic
import DkLaw.D.A20150187130

namespace DkLaw.C.B20160005105
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150187130", "18", 3⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

end DkLaw.C.B20160005105
