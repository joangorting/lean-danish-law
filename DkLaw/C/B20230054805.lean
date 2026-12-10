import DkLaw.Basic
import DkLaw.D.A20250125329

namespace DkLaw.C.B20230054805
open DkLaw

def extRefs_A20250125329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250125329", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "28 a", 0⟩]
def expectedExtFaults_A20250125329_0 : List ParaFault := []
theorem ext_verified_A20250125329_0 : checkExtParaRefsTo DkLaw.D.A20250125329.law extRefs_A20250125329_0 = expectedExtFaults_A20250125329_0 := by decide +kernel

end DkLaw.C.B20230054805
