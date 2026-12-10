import DkLaw.Basic
import DkLaw.D.A20240023029

namespace DkLaw.C.B20250029905
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240023029", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20240023029", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240023029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20240023029", "9", 7⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240023029 § 9, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

end DkLaw.C.B20250029905
