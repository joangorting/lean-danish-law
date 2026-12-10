import DkLaw.Basic
import DkLaw.D.A20230070329

namespace DkLaw.C.B20240156305
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "12", 7⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230070329 § 12, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20240156305
