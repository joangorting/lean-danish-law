import DkLaw.Basic
import DkLaw.D.A20200086930

namespace DkLaw.C.B20200200505
open DkLaw

def extRefs_A20200086930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200086930", "14", 5⟩]
def expectedExtFaults_A20200086930_0 : List ParaFault := []
theorem ext_verified_A20200086930_0 : checkExtParaRefsTo DkLaw.D.A20200086930.law extRefs_A20200086930_0 = expectedExtFaults_A20200086930_0 := by decide +kernel

end DkLaw.C.B20200200505
