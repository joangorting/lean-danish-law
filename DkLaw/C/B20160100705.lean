import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20160117829

namespace DkLaw.C.B20160100705
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20160117829", "2", 2⟩, ⟨"§ 23", "A20160117829", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 a", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "31 d", 1⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20160100705
