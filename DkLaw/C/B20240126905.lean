import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20240126905
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1", "A20240103129", "22 a", 1⟩, ⟨"§ 3", "A20240103129", "22 a", 1⟩, ⟨"§ 4, stk. 3", "A20240103129", "22 a", 1⟩, ⟨"§ 5, stk. 5", "A20240103129", "22 a", 1⟩, ⟨"§ 5, stk. 6", "A20240103129", "22 a", 1⟩, ⟨"§ 6", "A20240103129", "22 a", 1⟩, ⟨"§ 7, stk. 1", "A20240103129", "22 a", 0⟩, ⟨"§ 7, stk. 2", "A20240103129", "22 a", 1⟩, ⟨"§ 7, stk. 2", "A20240103129", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "22 a", 2⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20240126905
