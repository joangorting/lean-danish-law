import DkLaw.Basic
import DkLaw.D.A20130010029

namespace DkLaw.C.B20240014805
open DkLaw

def extRefs_A20130010029_0 : List ExtParaRef := [⟨"§ 1", "A20130010029", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20130010029", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20130010029", "16", 7⟩]
def expectedExtFaults_A20130010029_0 : List ParaFault := [⟨"§ 1", "A20130010029 § 16, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20130010029 § 16, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20130010029_0 : checkExtParaRefsTo DkLaw.D.A20130010029.law extRefs_A20130010029_0 = expectedExtFaults_A20130010029_0 := by decide +kernel

end DkLaw.C.B20240014805
