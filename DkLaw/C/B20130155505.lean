import DkLaw.Basic
import DkLaw.D.A20260097029

namespace DkLaw.C.B20130155505
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1", "A20260097029", "17", 3⟩, ⟨"§ 2, stk. 1", "A20260097029", "17", 3⟩, ⟨"§ 2, stk. 2", "A20260097029", "17", 3⟩, ⟨"§ 3, stk. 1", "A20260097029", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260097029", "17", 5⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260097029 § 17, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20130155505
