import DkLaw.Basic
import DkLaw.D.A20230070329

namespace DkLaw.C.B20240156105
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20230070329", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20230070329", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20240156105
