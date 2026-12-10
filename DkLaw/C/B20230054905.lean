import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125329

namespace DkLaw.C.B20230054905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "32 a", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125329_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250125329", "7", 0⟩, ⟨"§ 8, stk. 3", "A20250125329", "11", 0⟩, ⟨"§ 10, stk. 2", "A20250125329", "6", 2⟩, ⟨"§ 10, stk. 2", "A20250125329", "6", 3⟩, ⟨"§ 10, stk. 2", "A20250125329", "6", 4⟩, ⟨"§ 13, stk. 2", "A20250125329", "6", 0⟩, ⟨"§ 13, stk. 2", "A20250125329", "8 b", 0⟩, ⟨"§ 13, stk. 2", "A20250125329", "15 a", 0⟩, ⟨"§ 16, stk. 1", "A20250125329", "6", 0⟩, ⟨"§ 17, stk. 1", "A20250125329", "7", 0⟩, ⟨"§ 17, stk. 1", "A20250125329", "8", 0⟩, ⟨"§ 40, stk. 3", "A20250125329", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20250125329", "3", 7⟩, ⟨"Indledning (hjemmel)", "A20250125329", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250125329", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20250125329", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250125329", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20250125329", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20250125329", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20250125329", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "24 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250125329", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "28 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "28 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250125329", "29", 4⟩, ⟨"Indledning (hjemmel)", "A20250125329", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20250125329", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20250125329", "35", 2⟩]
def expectedExtFaults_A20250125329_0 : List ParaFault := []
theorem ext_verified_A20250125329_0 : checkExtParaRefsTo DkLaw.D.A20250125329.law extRefs_A20250125329_0 = expectedExtFaults_A20250125329_0 := by decide +kernel

end DkLaw.C.B20230054905
