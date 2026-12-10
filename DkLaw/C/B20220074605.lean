import DkLaw.Basic
import DkLaw.D.A20220034130

namespace DkLaw.C.B20220074605
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220034130", "145", 11⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

end DkLaw.C.B20220074605
