import DkLaw.Basic
import DkLaw.D.A20230128429

namespace DkLaw.C.B20210127205
open DkLaw

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 1", "A20230128429", "11 b", 3⟩, ⟨"§ 1", "A20230128429", "11 b", 4⟩, ⟨"§ 1", "A20230128429", "11 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230128429", "11 b", 7⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

end DkLaw.C.B20210127205
