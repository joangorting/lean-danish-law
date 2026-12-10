import DkLaw.Basic
import DkLaw.D.A20170041130

namespace DkLaw.C.B20170042505
open DkLaw

def extRefs_A20170041130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170041130", "1", 0⟩]
def expectedExtFaults_A20170041130_0 : List ParaFault := []
theorem ext_verified_A20170041130_0 : checkExtParaRefsTo DkLaw.D.A20170041130.law extRefs_A20170041130_0 = expectedExtFaults_A20170041130_0 := by decide +kernel

end DkLaw.C.B20170042505
