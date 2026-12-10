import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20250146905
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "93", 4⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200135029 § 93, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20250146905
