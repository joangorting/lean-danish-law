import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20250049405
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20240103129", "43 b", 0⟩, ⟨"§ 27, stk. 1", "A20240103129", "43 g", 0⟩, ⟨"§ 41, stk. 2", "A20240103129", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 c", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 d", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 f", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 3", "A20250128629", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14", 10⟩, ⟨"Indledning (hjemmel)", "A20250128629", "35 d", 4⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20250049405
