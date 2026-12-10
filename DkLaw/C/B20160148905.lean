import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20160148905
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 7", "A20230020529", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 d", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 h", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20160148905
