import DkLaw.Basic
import DkLaw.D.A20050029530

namespace DkLaw.C.B20190129905
open DkLaw

def extRefs_A20050029530_0 : List ExtParaRef := [⟨"§ 1", "A20050029530", "8", 1⟩, ⟨"§ 1", "A20050029530", "8", 2⟩, ⟨"§ 1", "A20050029530", "8", 3⟩, ⟨"§ 1", "A20050029530", "8", 4⟩, ⟨"§ 1", "A20050029530", "13", 1⟩, ⟨"§ 1", "A20050029530", "13", 2⟩, ⟨"§ 1", "A20050029530", "13", 3⟩, ⟨"§ 1", "A20050029530", "13", 4⟩, ⟨"§ 1", "A20050029530", "14", 2⟩, ⟨"§ 1", "A20050029530", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20050029530", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20050029530", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20050029530", "14", 2⟩]
def expectedExtFaults_A20050029530_0 : List ParaFault := []
theorem ext_verified_A20050029530_0 : checkExtParaRefsTo DkLaw.D.A20050029530.law extRefs_A20050029530_0 = expectedExtFaults_A20050029530_0 := by decide +kernel

end DkLaw.C.B20190129905
