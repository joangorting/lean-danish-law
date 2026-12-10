import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20070129205
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20160117829", "25 e", 3⟩, ⟨"§ 30, stk. 1", "A20160117829", "25 c", 1⟩, ⟨"§ 30, stk. 2", "A20160117829", "25 c", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "25 f", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "25 f", 5⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20070129205
