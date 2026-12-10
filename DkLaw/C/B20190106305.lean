import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260087029

namespace DkLaw.C.B20190106305
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260064129", "153", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20260064129 § 153", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260087029", "39", 2⟩, ⟨"§ 7", "A20260087029", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "39", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20190106305
