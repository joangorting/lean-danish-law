import DkLaw.Basic
import DkLaw.D.A20170153430

namespace DkLaw.C.B20210100105
open DkLaw

def extRefs_A20170153430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170153430", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20170153430", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20170153430", "17", 4⟩, ⟨"Indledning (hjemmel)", "A20170153430", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "44", 2⟩]
def expectedExtFaults_A20170153430_0 : List ParaFault := []
theorem ext_verified_A20170153430_0 : checkExtParaRefsTo DkLaw.D.A20170153430.law extRefs_A20170153430_0 = expectedExtFaults_A20170153430_0 := by decide +kernel

end DkLaw.C.B20210100105
