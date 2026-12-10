import DkLaw.Basic
import DkLaw.D.A20240023029

namespace DkLaw.C.B20090091305
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 15", "A20240023029", "16", 2⟩, ⟨"§ 16, stk. 1", "A20240023029", "17", 2⟩, ⟨"§ 16, stk. 2", "A20240023029", "17", 3⟩, ⟨"§ 16, stk. 3", "A20240023029", "17", 4⟩, ⟨"§ 16, stk. 4", "A20240023029", "17", 5⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := [⟨"§ 16, stk. 4", "A20240023029 § 17, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

end DkLaw.C.B20090091305
