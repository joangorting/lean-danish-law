import DkLaw.Basic
import DkLaw.D.A20200185330

namespace DkLaw.C.B20210096405
open DkLaw

def extRefs_A20200185330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200185330", "4", 10⟩]
def expectedExtFaults_A20200185330_0 : List ParaFault := []
theorem ext_verified_A20200185330_0 : checkExtParaRefsTo DkLaw.D.A20200185330.law extRefs_A20200185330_0 = expectedExtFaults_A20200185330_0 := by decide +kernel

end DkLaw.C.B20210096405
