import DkLaw.Basic
import DkLaw.D.A20240103629

namespace DkLaw.C.B20260109205
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "17 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "17 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "18 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103629 § 21 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240103629 § 21 b", "missing_para"⟩]
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

end DkLaw.C.B20260109205
