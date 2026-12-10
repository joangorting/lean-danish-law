import DkLaw.Basic
import DkLaw.D.A20140071130

namespace DkLaw.C.B20140139005
open DkLaw

def extRefs_A20140071130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140071130", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20140071130", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20140071130", "15", 0⟩]
def expectedExtFaults_A20140071130_0 : List ParaFault := []
theorem ext_verified_A20140071130_0 : checkExtParaRefsTo DkLaw.D.A20140071130.law extRefs_A20140071130_0 = expectedExtFaults_A20140071130_0 := by decide +kernel

end DkLaw.C.B20140139005
