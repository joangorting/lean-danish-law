import DkLaw.Basic
import DkLaw.D.A20240078929

namespace DkLaw.C.B20050145805
open DkLaw

def extRefs_A20240078929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240078929", "8", 2⟩, ⟨"§ 3, stk. 1", "A20240078929", "8", 2⟩, ⟨"§ 3, stk. 2", "A20240078929", "8", 2⟩, ⟨"§ 4", "A20240078929", "8", 1⟩, ⟨"§ 5, stk. 1", "A20240078929", "2", 1⟩, ⟨"§ 5, stk. 1", "A20240078929", "10", 1⟩, ⟨"§ 5, stk. 1", "A20240078929", "10", 2⟩, ⟨"§ 5, stk. 2", "A20240078929", "2", 1⟩]
def expectedExtFaults_A20240078929_0 : List ParaFault := []
theorem ext_verified_A20240078929_0 : checkExtParaRefsTo DkLaw.D.A20240078929.law extRefs_A20240078929_0 = expectedExtFaults_A20240078929_0 := by decide +kernel

end DkLaw.C.B20050145805
