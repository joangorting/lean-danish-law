import DkLaw.Basic
import DkLaw.D.A20250043530

namespace DkLaw.C.B20250062105
open DkLaw

def extRefs_A20250043530_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250043530", "5", 1⟩, ⟨"§ 5, stk. 1", "A20250043530", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20250043530", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250043530", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20250043530", "31", 3⟩]
def expectedExtFaults_A20250043530_0 : List ParaFault := []
theorem ext_verified_A20250043530_0 : checkExtParaRefsTo DkLaw.D.A20250043530.law extRefs_A20250043530_0 = expectedExtFaults_A20250043530_0 := by decide +kernel

end DkLaw.C.B20250062105
