import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20250183205
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 5", "A20160117829", "31 b", 1⟩, ⟨"§ 8, stk. 1", "A20160117829", "31 a", 0⟩, ⟨"§ 8, stk. 1", "A20160117829", "31 b", 0⟩, ⟨"§ 8, stk. 2", "A20160117829", "31 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30 c", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 a", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 b", 5⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 c", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 d", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20250183205
