import DkLaw.Basic
import DkLaw.D.A20180002929

namespace DkLaw.C.B20170143705
open DkLaw

def extRefs_A20180002929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20180002929", "2", 1⟩, ⟨"§ 1, stk. 2", "A20180002929", "2", 2⟩, ⟨"§ 2, stk. 1", "A20180002929", "2", 1⟩, ⟨"§ 2, stk. 3", "A20180002929", "2", 1⟩, ⟨"§ 4, stk. 1", "A20180002929", "5", 3⟩, ⟨"§ 4, stk. 1", "A20180002929", "5", 4⟩, ⟨"§ 4, stk. 1", "A20180002929", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20180002929", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20180002929", "5", 2⟩]
def expectedExtFaults_A20180002929_0 : List ParaFault := []
theorem ext_verified_A20180002929_0 : checkExtParaRefsTo DkLaw.D.A20180002929.law extRefs_A20180002929_0 = expectedExtFaults_A20180002929_0 := by decide +kernel

end DkLaw.C.B20170143705
