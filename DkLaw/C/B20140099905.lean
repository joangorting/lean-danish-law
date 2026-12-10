import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140099905
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260064129", "32", 6⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20260064129 § 32", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "4", 1⟩, ⟨"§ 4, stk. 3", "A20260087029", "21", 1⟩, ⟨"§ 10", "A20260087029", "48 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "21", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 b", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 10", "A20260087029 § 48 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260087029 § 21, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140099905
