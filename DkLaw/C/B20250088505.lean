import DkLaw.Basic
import DkLaw.D.A20200014529

namespace DkLaw.C.B20250088505
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200014529", "37", 4⟩, ⟨"Indledning (hjemmel)", "A20200014529", "37", 5⟩, ⟨"Indledning (hjemmel)", "A20200014529", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20200014529", "39", 5⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

end DkLaw.C.B20250088505
