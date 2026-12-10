import DkLaw.Basic
import DkLaw.D.A20240039629
import DkLaw.D.A20260087029

namespace DkLaw.C.B20220009005
open DkLaw

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "31", 3⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260087029", "5", 2⟩, ⟨"§ 8", "A20260087029", "5", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20220009005
