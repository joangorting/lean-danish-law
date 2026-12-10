import DkLaw.Basic
import DkLaw.D.A20220056530

namespace DkLaw.C.B20250128305
open DkLaw

def extRefs_A20220056530_0 : List ExtParaRef := [⟨"§ 10", "A20220056530", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20220056530", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20220056530", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20220056530", "13", 2⟩]
def expectedExtFaults_A20220056530_0 : List ParaFault := []
theorem ext_verified_A20220056530_0 : checkExtParaRefsTo DkLaw.D.A20220056530.law extRefs_A20220056530_0 = expectedExtFaults_A20220056530_0 := by decide +kernel

end DkLaw.C.B20250128305
