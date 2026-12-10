import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20070159905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043229", "333 a", 2⟩, ⟨"§ 6, stk. 1", "A20260043229", "333 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "333 a", 5⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260043229 § 333 a, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20070159905
