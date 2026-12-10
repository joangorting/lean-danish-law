import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20230063929

namespace DkLaw.C.B20170165205
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20230063929", "15", 0⟩, ⟨"§ 6, stk. 4", "A20230063929", "31", 0⟩, ⟨"§ 19, stk. 2", "A20230063929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "23", 6⟩, ⟨"Indledning (hjemmel)", "A20230063929", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 4⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20170165205
