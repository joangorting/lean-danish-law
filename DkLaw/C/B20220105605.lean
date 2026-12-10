import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20220105605
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 3", "A20260087029", "5", 5⟩, ⟨"§ 4", "A20260087029", "14 b", 1⟩, ⟨"§ 4", "A20260087029", "16", 1⟩, ⟨"§ 4", "A20260087029", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "5", 8⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260087029 § 5, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20220105605
