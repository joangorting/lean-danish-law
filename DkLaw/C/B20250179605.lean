import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240124329

namespace DkLaw.C.B20250179605
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 23", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 23", "A20240124329", "1 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.B20250179605
