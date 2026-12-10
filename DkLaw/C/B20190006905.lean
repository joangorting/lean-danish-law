import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20190006905
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 1", "A20160117829", "31 a", 2⟩, ⟨"§ 1", "A20160117829", "31 a", 3⟩, ⟨"§ 1", "A20160117829", "31 b", 1⟩, ⟨"§ 1", "A20160117829", "31 b", 2⟩, ⟨"§ 1", "A20160117829", "31 b", 3⟩, ⟨"§ 1", "A20160117829", "31 b", 4⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20190006905
