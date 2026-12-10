import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20210011605
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "65", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20210011605
