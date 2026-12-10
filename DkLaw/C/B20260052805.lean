import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260052805
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "74 a", 1⟩, ⟨"§ 2", "A20260080829", "53", 2⟩, ⟨"§ 2", "A20260080829", "53", 8⟩, ⟨"§ 3", "A20260080829", "75", 0⟩, ⟨"§ 8", "A20260080829", "74 a", 2⟩, ⟨"§ 8", "A20260080829", "75", 1⟩, ⟨"§ 9", "A20260080829", "53", 2⟩, ⟨"§ 9", "A20260080829", "53", 8⟩, ⟨"§ 10", "A20260080829", "53", 2⟩, ⟨"§ 10", "A20260080829", "53", 8⟩, ⟨"§ 11", "A20260080829", "53", 2⟩, ⟨"§ 11", "A20260080829", "53", 8⟩, ⟨"Indledning (hjemmel)", "A20260080829", "95", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260052805
