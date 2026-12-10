import DkLaw.Basic
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20110135705
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 3", "A20260097029", "1 a", 0⟩, ⟨"§ 4", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097629", "16", 0⟩, ⟨"§ 1, stk. 1", "A20260097629", "8 c", 3⟩, ⟨"§ 5", "A20260097629", "9 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20110135705
