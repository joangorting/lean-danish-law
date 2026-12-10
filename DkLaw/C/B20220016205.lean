import DkLaw.Basic
import DkLaw.D.A20240023029
import DkLaw.D.A20250020629

namespace DkLaw.C.B20220016205
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20240023029", "9", 1⟩, ⟨"§ 6, stk. 4", "A20240023029", "8", 5⟩, ⟨"§ 6, stk. 4", "A20240023029", "10", 4⟩, ⟨"§ 6, stk. 4", "A20240023029", "10", 6⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 29, stk. 1", "A20250020629", "3", 0⟩, ⟨"§ 29, stk. 1", "A20250020629", "10", 1⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20220016205
