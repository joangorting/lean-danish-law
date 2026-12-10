import DkLaw.Basic
import DkLaw.D.A20200011529

namespace DkLaw.C.B20150176805
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011529", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "5 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "24", 0⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

end DkLaw.C.B20150176805
