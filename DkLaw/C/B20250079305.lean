import DkLaw.Basic
import DkLaw.D.A20170153430

namespace DkLaw.C.B20250079305
open DkLaw

def extRefs_A20170153430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170153430", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "46", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "48", 0⟩]
def expectedExtFaults_A20170153430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20170153430 § 22 a", "missing_para"⟩]
theorem ext_verified_A20170153430_0 : checkExtParaRefsTo DkLaw.D.A20170153430.law extRefs_A20170153430_0 = expectedExtFaults_A20170153430_0 := by decide +kernel

end DkLaw.C.B20250079305
