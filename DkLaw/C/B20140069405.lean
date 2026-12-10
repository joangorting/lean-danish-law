import DkLaw.Basic
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140069405
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260070029", "3", 1⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "23", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140069405
