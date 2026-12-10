import DkLaw.Basic
import DkLaw.D.A20260058729
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260074729
open DkLaw

def extRefs_A20260058729_0 : List ExtParaRef := [⟨"§ 1 b, stk. 2", "A20260058729", "12", 2⟩]
def expectedExtFaults_A20260058729_0 : List ParaFault := []
theorem ext_verified_A20260058729_0 : checkExtParaRefsTo DkLaw.D.A20260058729.law extRefs_A20260058729_0 = expectedExtFaults_A20260058729_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1 b, stk. 2", "A20260087029", "44", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260074729
