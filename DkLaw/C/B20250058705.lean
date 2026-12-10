import DkLaw.Basic
import DkLaw.D.A20250110529

namespace DkLaw.C.B20250058705
open DkLaw

def extRefs_A20250110529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250110529", "3", 10⟩]
def expectedExtFaults_A20250110529_0 : List ParaFault := []
theorem ext_verified_A20250110529_0 : checkExtParaRefsTo DkLaw.D.A20250110529.law extRefs_A20250110529_0 = expectedExtFaults_A20250110529_0 := by decide +kernel

end DkLaw.C.B20250058705
