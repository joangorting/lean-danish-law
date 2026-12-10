import DkLaw.Basic
import DkLaw.D.A20050029530

namespace DkLaw.C.B20240081805
open DkLaw

def extRefs_A20050029530_0 : List ExtParaRef := [⟨"§ 1", "A20050029530", "3", 0⟩, ⟨"§ 1", "A20050029530", "4", 0⟩, ⟨"§ 1", "A20050029530", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20050029530", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20050029530", "14", 2⟩]
def expectedExtFaults_A20050029530_0 : List ParaFault := []
theorem ext_verified_A20050029530_0 : checkExtParaRefsTo DkLaw.D.A20050029530.law extRefs_A20050029530_0 = expectedExtFaults_A20050029530_0 := by decide +kernel

end DkLaw.C.B20240081805
