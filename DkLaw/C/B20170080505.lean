import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20250003229
import DkLaw.D.B20170013105

namespace DkLaw.C.B20170080505
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20250003229", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 4⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 10⟩, ⟨"Indledning (hjemmel)", "A20250003229", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "58", 4⟩, ⟨"Indledning (hjemmel)", "A20250003229", "58 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20170013105_0 : List ExtParaRef := [⟨"§ 23, stk. 2", "B20170013105", "7", 0⟩, ⟨"§ 23, stk. 3", "B20170013105", "9", 2⟩]
def expectedExtFaults_B20170013105_0 : List ParaFault := []
theorem ext_verified_B20170013105_0 : checkExtParaRefsTo DkLaw.D.B20170013105.law extRefs_B20170013105_0 = expectedExtFaults_B20170013105_0 := by decide +kernel

end DkLaw.C.B20170080505
