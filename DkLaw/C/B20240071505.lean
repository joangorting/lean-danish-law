import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20240071505
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1", "A20240103129", "14", 1⟩, ⟨"§ 2, stk. 1", "A20240103129", "14", 1⟩, ⟨"§ 2, stk. 1", "A20240103129", "14", 2⟩, ⟨"§ 2, stk. 1", "A20240103129", "14", 3⟩, ⟨"§ 2, stk. 1", "A20240103129", "14", 4⟩, ⟨"§ 6", "A20240103129", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "14", 8⟩, ⟨"Indledning (hjemmel)", "A20240103129", "14 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "14 a", 3⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20240071505
