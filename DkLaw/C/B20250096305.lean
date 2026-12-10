import DkLaw.Basic
import DkLaw.D.A20250043530

namespace DkLaw.C.B20250096305
open DkLaw

def extRefs_A20250043530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250043530", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20250043530", "31", 3⟩]
def expectedExtFaults_A20250043530_0 : List ParaFault := []
theorem ext_verified_A20250043530_0 : checkExtParaRefsTo DkLaw.D.A20250043530.law extRefs_A20250043530_0 = expectedExtFaults_A20250043530_0 := by decide +kernel

end DkLaw.C.B20250096305
