import DkLaw.Basic
import DkLaw.D.A20250069630

namespace DkLaw.C.B20250078805
open DkLaw

def extRefs_A20250069630_0 : List ExtParaRef := [⟨"§ 2", "A20250069630", "1", 0⟩, ⟨"§ 2", "A20250069630", "2", 0⟩, ⟨"§ 2", "A20250069630", "3", 0⟩, ⟨"§ 2", "A20250069630", "8", 0⟩, ⟨"§ 3", "A20250069630", "5", 1⟩, ⟨"§ 7, stk. 1", "A20250069630", "11", 1⟩, ⟨"§ 8, stk. 1", "A20250069630", "11", 1⟩, ⟨"§ 9, stk. 1", "A20250069630", "11", 2⟩, ⟨"§ 9, stk. 1", "A20250069630", "11", 3⟩, ⟨"§ 9, stk. 1", "A20250069630", "11", 4⟩, ⟨"§ 9, stk. 2", "A20250069630", "11", 2⟩, ⟨"§ 9, stk. 3", "A20250069630", "11", 3⟩, ⟨"§ 14", "A20250069630", "8", 0⟩, ⟨"§ 14", "A20250069630", "12", 0⟩, ⟨"§ 14", "A20250069630", "15", 0⟩, ⟨"§ 16, stk. 1", "A20250069630", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20250069630", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20250069630", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250069630", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20250069630", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20250069630", "21", 4⟩]
def expectedExtFaults_A20250069630_0 : List ParaFault := []
theorem ext_verified_A20250069630_0 : checkExtParaRefsTo DkLaw.D.A20250069630.law extRefs_A20250069630_0 = expectedExtFaults_A20250069630_0 := by decide +kernel

end DkLaw.C.B20250078805
