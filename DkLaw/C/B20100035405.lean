import DkLaw.Basic
import DkLaw.D.A20230049429

namespace DkLaw.C.B20100035405
open DkLaw

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230049429", "7", 0⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := []
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

end DkLaw.C.B20100035405
