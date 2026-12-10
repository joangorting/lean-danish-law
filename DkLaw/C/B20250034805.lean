import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20250034805
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230027129", "4", 10⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230027129 § 4, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 4", "A20250128629", "18", 1⟩, ⟨"§ 4", "A20250128629", "23", 1⟩, ⟨"§ 4", "A20250128629", "12", 1⟩, ⟨"§ 4", "A20250128629", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "2 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "18", 6⟩, ⟨"Indledning (hjemmel)", "A20250128629", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "41 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20250034805
