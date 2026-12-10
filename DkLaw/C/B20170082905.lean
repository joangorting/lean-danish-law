import DkLaw.Basic
import DkLaw.D.A20240102129

namespace DkLaw.C.B20170082905
open DkLaw

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 1", "A20240102129", "10", 1⟩, ⟨"§ 2", "A20240102129", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20240102129", "10", 7⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

end DkLaw.C.B20170082905
