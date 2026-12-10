import DkLaw.Basic
import DkLaw.D.A19960022430

namespace DkLaw.C.B20150122205
open DkLaw

def extRefs_A19960022430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19960022430", "1", 2⟩, ⟨"Indledning (hjemmel)", "A19960022430", "5", 0⟩]
def expectedExtFaults_A19960022430_0 : List ParaFault := []
theorem ext_verified_A19960022430_0 : checkExtParaRefsTo DkLaw.D.A19960022430.law extRefs_A19960022430_0 = expectedExtFaults_A19960022430_0 := by decide +kernel

end DkLaw.C.B20150122205
