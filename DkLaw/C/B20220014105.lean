import DkLaw.Basic
import DkLaw.D.A20240126829

namespace DkLaw.C.B20220014105
open DkLaw

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240126829", "40 a", 0⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

end DkLaw.C.B20220014105
