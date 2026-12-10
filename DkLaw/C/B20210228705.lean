import DkLaw.Basic
import DkLaw.D.A20230020529
import DkLaw.D.B20250157105

namespace DkLaw.C.B20210228705
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 7", "A20230020529", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 d", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 h", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_B20250157105_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "B20250157105", "78", 0⟩, ⟨"§ 12, stk. 1", "B20250157105", "13", 0⟩]
def expectedExtFaults_B20250157105_0 : List ParaFault := []
theorem ext_verified_B20250157105_0 : checkExtParaRefsTo DkLaw.D.B20250157105.law extRefs_B20250157105_0 = expectedExtFaults_B20250157105_0 := by decide +kernel

end DkLaw.C.B20210228705
