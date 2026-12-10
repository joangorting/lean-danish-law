import DkLaw.Basic
import DkLaw.D.A20180021929

namespace DkLaw.C.B20240156505
open DkLaw

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20180021929", "10", 1⟩, ⟨"§ 1, stk. 2", "A20180021929", "7 a", 1⟩, ⟨"§ 2", "A20180021929", "3", 1⟩, ⟨"§ 2", "A20180021929", "3", 2⟩, ⟨"§ 7, stk. 1", "A20180021929", "7 a", 1⟩, ⟨"§ 8, stk. 1", "A20180021929", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20180021929", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20180021929", "10", 6⟩, ⟨"Indledning (hjemmel)", "A20180021929", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20180021929", "34", 3⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

end DkLaw.C.B20240156505
