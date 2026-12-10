import DkLaw.Basic
import DkLaw.D.A20240157530

namespace DkLaw.C.B20240161605
open DkLaw

def extRefs_A20240157530_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240157530", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20240157530", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20240157530", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240157530", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240157530", "9", 0⟩]
def expectedExtFaults_A20240157530_0 : List ParaFault := []
theorem ext_verified_A20240157530_0 : checkExtParaRefsTo DkLaw.D.A20240157530.law extRefs_A20240157530_0 = expectedExtFaults_A20240157530_0 := by decide +kernel

end DkLaw.C.B20240161605
