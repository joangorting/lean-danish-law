import DkLaw.Basic
import DkLaw.D.A20250043530

namespace DkLaw.C.B20250106905
open DkLaw

def extRefs_A20250043530_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20250043530", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20250043530", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20250043530", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20250043530", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20250043530", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20250043530", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250043530", "31", 3⟩]
def expectedExtFaults_A20250043530_0 : List ParaFault := []
theorem ext_verified_A20250043530_0 : checkExtParaRefsTo DkLaw.D.A20250043530.law extRefs_A20250043530_0 = expectedExtFaults_A20250043530_0 := by decide +kernel

end DkLaw.C.B20250106905
