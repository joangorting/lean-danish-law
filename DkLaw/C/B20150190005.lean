import DkLaw.Basic
import DkLaw.D.A20090038430

namespace DkLaw.C.B20150190005
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090038430", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20090038430", "16 a", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20090038430 § 16 a", "missing_para"⟩]
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

end DkLaw.C.B20150190005
