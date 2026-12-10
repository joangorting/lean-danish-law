import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20120077205
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250033129", "140", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260054429", "19", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20120077205
