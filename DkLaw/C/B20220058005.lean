import DkLaw.Basic
import DkLaw.D.A20260068029

namespace DkLaw.C.B20220058005
open DkLaw

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260068029", "37 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260068029", "37 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260068029", "87", 2⟩, ⟨"Indledning (hjemmel)", "A20260068029", "88", 2⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260068029 § 88", "repealed_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20220058005
