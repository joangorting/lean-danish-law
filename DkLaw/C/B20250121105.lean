import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B20250121105
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20250174129", "14", 2⟩, ⟨"§ 4", "A20250174129", "13", 1⟩, ⟨"§ 5, stk. 2", "A20250174129", "13", 1⟩, ⟨"§ 10, stk. 3", "A20250174129", "13", 1⟩, ⟨"§ 12", "A20250174129", "18", 3⟩, ⟨"§ 13, stk. 3", "A20250174129", "18", 3⟩, ⟨"§ 14", "A20250174129", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20250174129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20250174129", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20250174129", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20250174129", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20250174129", "33", 6⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B20250121105
