import DkLaw.Basic
import DkLaw.D.A20230020529
import DkLaw.D.B20150155105

namespace DkLaw.C.B20260067005
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_B20150155105_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "B20150155105", "7", 2⟩, ⟨"§ 4, stk. 3", "B20150155105", "7", 3⟩, ⟨"§ 4, stk. 3", "B20150155105", "7", 5⟩]
def expectedExtFaults_B20150155105_0 : List ParaFault := []
theorem ext_verified_B20150155105_0 : checkExtParaRefsTo DkLaw.D.B20150155105.law extRefs_B20150155105_0 = expectedExtFaults_B20150155105_0 := by decide +kernel

end DkLaw.C.B20260067005
