import DkLaw.Basic
import DkLaw.D.A20140058129

namespace DkLaw.C.B20180020705
open DkLaw

def extRefs_A20140058129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140058129", "1", 2⟩]
def expectedExtFaults_A20140058129_0 : List ParaFault := []
theorem ext_verified_A20140058129_0 : checkExtParaRefsTo DkLaw.D.A20140058129.law extRefs_A20140058129_0 = expectedExtFaults_A20140058129_0 := by decide +kernel

end DkLaw.C.B20180020705
