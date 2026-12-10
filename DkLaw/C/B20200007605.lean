import DkLaw.Basic
import DkLaw.D.A20200113129

namespace DkLaw.C.B20200007605
open DkLaw

def extRefs_A20200113129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200113129", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20200113129", "26", 3⟩]
def expectedExtFaults_A20200113129_0 : List ParaFault := []
theorem ext_verified_A20200113129_0 : checkExtParaRefsTo DkLaw.D.A20200113129.law extRefs_A20200113129_0 = expectedExtFaults_A20200113129_0 := by decide +kernel

end DkLaw.C.B20200007605
