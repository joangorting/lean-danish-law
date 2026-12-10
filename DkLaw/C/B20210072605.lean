import DkLaw.Basic
import DkLaw.D.A20260062429

namespace DkLaw.C.B20210072605
open DkLaw

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 1", "A20260062429", "49", 0⟩, ⟨"§ 1", "A20260062429", "51", 0⟩, ⟨"§ 2", "A20260062429", "54", 0⟩, ⟨"Indledning (hjemmel)", "A20260062429", "74", 8⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20210072605
