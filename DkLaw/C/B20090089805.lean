import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20090089805
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 4⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20090089805
