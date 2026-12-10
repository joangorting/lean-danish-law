import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20140056305
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20160117829", "23", 0⟩, ⟨"§ 13, stk. 5", "A20160117829", "24", 0⟩, ⟨"§ 14, stk. 2", "A20160117829", "23", 0⟩, ⟨"§ 14, stk. 2", "A20160117829", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31", 2⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20140056305
