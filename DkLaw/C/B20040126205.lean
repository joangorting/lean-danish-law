import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20040126205
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260095329", "9", 4⟩, ⟨"§ 3, stk. 1", "A20260095329", "4", 2⟩, ⟨"§ 3, stk. 2", "A20260095329", "9", 4⟩, ⟨"§ 3, stk. 3", "A20260095329", "11", 5⟩, ⟨"§ 3, stk. 4", "A20260095329", "42 b", 2⟩, ⟨"§ 3, stk. 5", "A20260095329", "42 b", 2⟩, ⟨"§ 3, stk. 6", "A20260095329", "42 b", 4⟩, ⟨"§ 3, stk. 7", "A20260095329", "42 b", 5⟩, ⟨"§ 3, stk. 8", "A20260095329", "42 b", 6⟩, ⟨"§ 3, stk. 9", "A20260095329", "42 b", 10⟩, ⟨"§ 3, stk. 10", "A20260095329", "42 b", 12⟩, ⟨"§ 3, stk. 11", "A20260095329", "43 a", 5⟩, ⟨"§ 3, stk. 12", "A20260095329", "43 a", 6⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := [⟨"§ 3, stk. 11", "A20260095329 § 43 a", "repealed_para"⟩, ⟨"§ 3, stk. 12", "A20260095329 § 43 a", "repealed_para"⟩]
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20040126205
