import DkLaw.Basic
import DkLaw.D.A20240103629

namespace DkLaw.C.B20250119305
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103629 § 12", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20240103629 § 21 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240103629 § 21 b", "missing_para"⟩]
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

end DkLaw.C.B20250119305
