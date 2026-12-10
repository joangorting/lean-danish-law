import DkLaw.Basic
import DkLaw.D.A20030032630

namespace DkLaw.C.B20130082805
open DkLaw

def extRefs_A20030032630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20030032630", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20030032630", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20030032630", "5", 4⟩]
def expectedExtFaults_A20030032630_0 : List ParaFault := []
theorem ext_verified_A20030032630_0 : checkExtParaRefsTo DkLaw.D.A20030032630.law extRefs_A20030032630_0 = expectedExtFaults_A20030032630_0 := by decide +kernel

end DkLaw.C.B20130082805
