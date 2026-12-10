import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260045329

namespace DkLaw.C.B20200112205
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240028029", "55", 4⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260045329", "1", 2⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20200112205
