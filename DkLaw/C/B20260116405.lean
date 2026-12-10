import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20260116405
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20160117829", "25 f", 3⟩, ⟨"§ 2, stk. 1", "A20160117829", "25 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "25 f", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 7⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160117829 § 28, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20260116405
