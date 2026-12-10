import DkLaw.Basic
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230134905
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250128629", "47 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "23 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250128629 § 23 a", "repealed_para"⟩]
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230134905
