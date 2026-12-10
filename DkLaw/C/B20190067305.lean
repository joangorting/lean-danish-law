import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.B20050050205

namespace DkLaw.C.B20190067305
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "15 a", 3⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_B20050050205_0 : List ExtParaRef := [⟨"§ 3", "B20050050205", "16", 0⟩]
def expectedExtFaults_B20050050205_0 : List ParaFault := []
theorem ext_verified_B20050050205_0 : checkExtParaRefsTo DkLaw.D.B20050050205.law extRefs_B20050050205_0 = expectedExtFaults_B20050050205_0 := by decide +kernel

end DkLaw.C.B20190067305
