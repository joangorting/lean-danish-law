import DkLaw.Basic
import DkLaw.D.A20170153430

namespace DkLaw.C.B20240079705
open DkLaw

def extRefs_A20170153430_0 : List ExtParaRef := [⟨"§ 2", "A20170153430", "5", 1⟩, ⟨"§ 2", "A20170153430", "5", 3⟩, ⟨"§ 2", "A20170153430", "8", 1⟩, ⟨"§ 2", "A20170153430", "4", 5⟩, ⟨"§ 2", "A20170153430", "5", 2⟩, ⟨"§ 8, stk. 2", "A20170153430", "46", 1⟩, ⟨"§ 8, stk. 3", "A20170153430", "46", 3⟩, ⟨"§ 8, stk. 4", "A20170153430", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20170153430", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20170153430", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20170153430", "46", 1⟩]
def expectedExtFaults_A20170153430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20170153430 § 22 a", "missing_para"⟩]
theorem ext_verified_A20170153430_0 : checkExtParaRefsTo DkLaw.D.A20170153430.law extRefs_A20170153430_0 = expectedExtFaults_A20170153430_0 := by decide +kernel

end DkLaw.C.B20240079705
