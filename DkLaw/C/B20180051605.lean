import DkLaw.Basic
import DkLaw.D.A20170023129

namespace DkLaw.C.B20180051605
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170023129", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20170023129", "8", 2⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

end DkLaw.C.B20180051605
