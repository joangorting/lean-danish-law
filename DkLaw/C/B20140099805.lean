import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140099805
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20140043329", "24", 0⟩, ⟨"§ 9, stk. 2", "A20140043329", "16", 0⟩, ⟨"§ 10", "A20140043329", "3", 0⟩, ⟨"§ 14", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260087029", "51 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 a", 5⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140099805
