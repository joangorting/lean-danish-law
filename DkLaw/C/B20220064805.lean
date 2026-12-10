import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.B20220064805
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260001329", "67", 1⟩, ⟨"Indledning (hjemmel)", "A20260001329", "67", 4⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20220064805
