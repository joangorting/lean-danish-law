import DkLaw.Basic
import DkLaw.D.A20230068229

namespace DkLaw.C.B20260116605
open DkLaw

def extRefs_A20230068229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230068229", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20230068229", "1 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230068229", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20230068229", "6", 3⟩]
def expectedExtFaults_A20230068229_0 : List ParaFault := []
theorem ext_verified_A20230068229_0 : checkExtParaRefsTo DkLaw.D.A20230068229.law extRefs_A20230068229_0 = expectedExtFaults_A20230068229_0 := by decide +kernel

end DkLaw.C.B20260116605
