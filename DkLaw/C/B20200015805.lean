import DkLaw.Basic
import DkLaw.D.A19830015030

namespace DkLaw.C.B20200015805
open DkLaw

def extRefs_A19830015030_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A19830015030", "1", 4⟩, ⟨"Indledning (hjemmel)", "A19830015030", "1", 5⟩]
def expectedExtFaults_A19830015030_0 : List ParaFault := [⟨"§ 1, stk. 3", "A19830015030 § 1, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A19830015030 § 1, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A19830015030_0 : checkExtParaRefsTo DkLaw.D.A19830015030.law extRefs_A19830015030_0 = expectedExtFaults_A19830015030_0 := by decide +kernel

end DkLaw.C.B20200015805
