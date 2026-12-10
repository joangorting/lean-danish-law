import DkLaw.Basic
import DkLaw.D.A20230049429

namespace DkLaw.C.B20110020605
open DkLaw

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20230049429", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20230049429", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20230049429", "12", 0⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := []
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

end DkLaw.C.B20110020605
