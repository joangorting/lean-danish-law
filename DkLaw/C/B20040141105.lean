import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029

namespace DkLaw.C.B20040141105
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2", "A20240046029", "56", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 2", "A20240104029", "2", 5⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

end DkLaw.C.B20040141105
