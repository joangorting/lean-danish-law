import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20120003905
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064129", "100", 0⟩, ⟨"§ 2, stk. 2", "A20260064129", "100", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260068029", "8", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20120003905
