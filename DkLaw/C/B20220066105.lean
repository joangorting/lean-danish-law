import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20220066105
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250068129", "49", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20220066105
