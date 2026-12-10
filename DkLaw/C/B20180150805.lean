import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190028029

namespace DkLaw.C.B20180150805
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190028029_0 : List ExtParaRef := [⟨"§ 1", "A20190028029", "1", 0⟩]
def expectedExtFaults_A20190028029_0 : List ParaFault := []
theorem ext_verified_A20190028029_0 : checkExtParaRefsTo DkLaw.D.A20190028029.law extRefs_A20190028029_0 = expectedExtFaults_A20190028029_0 := by decide +kernel

end DkLaw.C.B20180150805
