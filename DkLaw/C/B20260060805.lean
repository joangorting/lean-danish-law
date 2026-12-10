import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260060805
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044229", "2", 0⟩, ⟨"§ 1, stk. 1", "A20260044229", "3", 0⟩, ⟨"§ 7, stk. 1", "A20260044229", "5", 0⟩, ⟨"§ 7, stk. 1", "A20260044229", "19", 0⟩, ⟨"§ 7, stk. 1", "A20260044229", "25", 0⟩, ⟨"§ 7, stk. 1", "A20260044229", "27", 0⟩, ⟨"§ 14, stk. 1", "A20260044229", "23", 0⟩, ⟨"§ 14, stk. 1", "A20260044229", "24", 0⟩, ⟨"§ 14, stk. 1", "A20260044229", "12", 1⟩, ⟨"§ 14, stk. 1", "A20260044229", "13", 0⟩, ⟨"§ 14, stk. 1", "A20260044229", "20", 0⟩, ⟨"§ 28", "A20260044229", "23", 0⟩, ⟨"§ 28", "A20260044229", "24", 0⟩, ⟨"§ 37, stk. 2", "A20260044229", "23", 0⟩, ⟨"§ 37, stk. 2", "A20260044229", "24", 0⟩, ⟨"§ 47", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6 d", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260044229", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := [⟨"§ 14, stk. 1", "A20260044229 § 13", "repealed_para"⟩]
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260060805
