import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20200023005
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "22", 8⟩, ⟨"§ 1", "A20260087029", "22", 9⟩, ⟨"§ 1", "A20260087029", "22", 10⟩, ⟨"§ 2, stk. 1", "A20260087029", "2", 1⟩, ⟨"§ 2, stk. 1", "A20260087029", "19", 1⟩, ⟨"§ 4, stk. 2", "A20260087029", "22", 9⟩, ⟨"§ 4, stk. 2", "A20260087029", "22", 10⟩, ⟨"§ 4, stk. 2", "A20260087029", "9", 8⟩, ⟨"§ 4, stk. 2", "A20260087029", "14", 6⟩, ⟨"§ 5, stk. 2", "A20260087029", "9", 6⟩, ⟨"§ 7, stk. 1", "A20260087029", "22", 9⟩, ⟨"§ 7, stk. 2", "A20260087029", "22", 10⟩, ⟨"§ 7, stk. 3", "A20260087029", "22", 9⟩, ⟨"§ 7, stk. 3", "A20260087029", "22", 10⟩, ⟨"Indledning (hjemmel)", "A20260087029", "22", 13⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260087029 § 22, stk. 13", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20200023005
