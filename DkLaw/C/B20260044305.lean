import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20260044305
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"§ 42, stk. 1", "A20250003229", "31", 1⟩, ⟨"§ 42, stk. 1", "A20250003229", "52", 3⟩, ⟨"§ 42, stk. 2", "A20250003229", "31", 1⟩, ⟨"§ 42, stk. 2", "A20250003229", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "52", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20260044305
