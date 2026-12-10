import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250150029

namespace DkLaw.C.A20210041430
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3", "A20250150029", "8 a", 2⟩, ⟨"§ 3", "A20250150029", "12", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20210041430
