import DkLaw.Basic
import DkLaw.D.A20230070329

namespace DkLaw.C.B19840052205
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1", "A20230070329", "76", 0⟩, ⟨"§ 9", "A20230070329", "76", 4⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := [⟨"§ 9", "A20230070329 § 76, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B19840052205
