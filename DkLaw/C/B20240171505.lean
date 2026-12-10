import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20240171505
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 41", "A20260087029", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "9", 11⟩, ⟨"Indledning (hjemmel)", "A20260087029", "10", 1⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260087029 § 9, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20240171505
