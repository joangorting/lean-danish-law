import DkLaw.Basic
import DkLaw.D.A20250025830

namespace DkLaw.C.B20250026005
open DkLaw

def extRefs_A20250025830_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250025830", "2", 0⟩, ⟨"§ 2, stk. 3", "A20250025830", "8", 0⟩, ⟨"§ 30", "A20250025830", "26", 0⟩, ⟨"§ 104, stk. 1", "A20250025830", "26", 0⟩, ⟨"§ 116, stk. 5", "A20250025830", "5", 2⟩, ⟨"§ 120, stk. 3", "A20250025830", "22", 1⟩, ⟨"§ 121", "A20250025830", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20250025830", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250025830", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20250025830", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "19", 4⟩, ⟨"Indledning (hjemmel)", "A20250025830", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20250025830", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250025830", "23", 4⟩, ⟨"Indledning (hjemmel)", "A20250025830", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20250025830", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20250025830", "37", 4⟩]
def expectedExtFaults_A20250025830_0 : List ParaFault := []
theorem ext_verified_A20250025830_0 : checkExtParaRefsTo DkLaw.D.A20250025830.law extRefs_A20250025830_0 = expectedExtFaults_A20250025830_0 := by decide +kernel

end DkLaw.C.B20250026005
