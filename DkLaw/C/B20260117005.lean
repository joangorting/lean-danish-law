import DkLaw.Basic
import DkLaw.D.A20230020529
import DkLaw.D.B20250157105

namespace DkLaw.C.B20260117005
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_B20250157105_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20250157105", "5", 4⟩, ⟨"§ 4, stk. 1", "B20250157105", "27", 1⟩]
def expectedExtFaults_B20250157105_0 : List ParaFault := [⟨"§ 4, stk. 1", "B20250157105 § 5, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20250157105_0 : checkExtParaRefsTo DkLaw.D.B20250157105.law extRefs_B20250157105_0 = expectedExtFaults_B20250157105_0 := by decide +kernel

end DkLaw.C.B20260117005
