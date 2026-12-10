import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20170054105
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 20", "A20160117829", "18", 0⟩, ⟨"§ 24", "A20160117829", "23", 0⟩, ⟨"§ 24", "A20160117829", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "16 c", 6⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30 c", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20170054105
