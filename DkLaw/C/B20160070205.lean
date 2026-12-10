import DkLaw.Basic
import DkLaw.D.A20160120129

namespace DkLaw.C.B20160070205
open DkLaw

def extRefs_A20160120129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160120129", "5 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160120129", "5 b", 0⟩]
def expectedExtFaults_A20160120129_0 : List ParaFault := []
theorem ext_verified_A20160120129_0 : checkExtParaRefsTo DkLaw.D.A20160120129.law extRefs_A20160120129_0 = expectedExtFaults_A20160120129_0 := by decide +kernel

end DkLaw.C.B20160070205
