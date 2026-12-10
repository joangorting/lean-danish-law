import DkLaw.Basic
import DkLaw.D.A20170023630

namespace DkLaw.C.B20170122005
open DkLaw

def extRefs_A20170023630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170023630", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20170023630", "2", 3⟩]
def expectedExtFaults_A20170023630_0 : List ParaFault := []
theorem ext_verified_A20170023630_0 : checkExtParaRefsTo DkLaw.D.A20170023630.law extRefs_A20170023630_0 = expectedExtFaults_A20170023630_0 := by decide +kernel

end DkLaw.C.B20170122005
