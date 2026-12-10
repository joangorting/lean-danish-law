import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20260055405
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1", "A20240103129", "13", 0⟩, ⟨"§ 2", "A20240103129", "13", 0⟩, ⟨"§ 4, stk. 1", "A20240103129", "13", 0⟩, ⟨"§ 4, stk. 5", "A20240103129", "9", 1⟩, ⟨"§ 9", "A20240103129", "6 a", 0⟩, ⟨"§ 14, stk. 1", "A20240103129", "9", 1⟩, ⟨"§ 14, stk. 1", "A20240103129", "9", 3⟩, ⟨"§ 14, stk. 1", "A20240103129", "9", 6⟩, ⟨"§ 15, stk. 1", "A20240103129", "9", 0⟩, ⟨"§ 23, stk. 3", "A20240103129", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "9", 11⟩, ⟨"Indledning (hjemmel)", "A20240103129", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "14 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "14 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20260055405
