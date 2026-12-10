import DkLaw.Basic
import DkLaw.D.A20240028929

namespace DkLaw.C.A20200014529
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20240028929", "10", 1⟩, ⟨"§ 11, stk. 2", "A20240028929", "10", 2⟩, ⟨"§ 11, stk. 2", "A20240028929", "10", 3⟩, ⟨"§ 11, stk. 2", "A20240028929", "10", 4⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

end DkLaw.C.A20200014529
