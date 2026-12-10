import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20210163605
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1", "A20240100829", "74 a", 2⟩, ⟨"§ 3", "A20240100829", "74 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "74 a", 5⟩, ⟨"Indledning (hjemmel)", "A20240100829", "74 a", 6⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20210163605
