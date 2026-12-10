import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20150155105
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1", "A20230020529", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 e", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "50", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "121", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20150155105
