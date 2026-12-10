import DkLaw.Basic
import DkLaw.D.A20230020529
import DkLaw.D.B20250157105

namespace DkLaw.C.B20210240205
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230020529", "62", 0⟩, ⟨"§ 1, stk. 2", "A20230020529", "63", 2⟩, ⟨"§ 16, stk. 1", "A20230020529", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "109", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "109", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_B20250157105_0 : List ExtParaRef := [⟨"§ 2", "B20250157105", "41", 0⟩]
def expectedExtFaults_B20250157105_0 : List ParaFault := []
theorem ext_verified_B20250157105_0 : checkExtParaRefsTo DkLaw.D.B20250157105.law extRefs_B20250157105_0 = expectedExtFaults_B20250157105_0 := by decide +kernel

end DkLaw.C.B20210240205
