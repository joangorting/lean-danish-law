import DkLaw.Basic
import DkLaw.D.A20180021929

namespace DkLaw.C.B20240156605
open DkLaw

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"§ 3", "A20180021929", "1", 3⟩, ⟨"§ 3", "A20180021929", "22", 1⟩, ⟨"§ 3", "A20180021929", "22", 3⟩, ⟨"§ 3", "A20180021929", "24", 1⟩, ⟨"§ 3", "A20180021929", "24", 3⟩, ⟨"§ 3", "A20180021929", "24", 4⟩, ⟨"§ 3", "A20180021929", "25", 1⟩, ⟨"§ 5, stk. 2", "A20180021929", "12", 1⟩, ⟨"§ 5, stk. 2", "A20180021929", "12", 3⟩, ⟨"§ 9, stk. 2", "A20180021929", "10", 1⟩, ⟨"§ 9, stk. 2", "A20180021929", "3", 1⟩, ⟨"§ 9, stk. 2", "A20180021929", "3", 2⟩, ⟨"§ 9, stk. 2", "A20180021929", "7 a", 1⟩, ⟨"§ 9, stk. 2", "A20180021929", "8", 1⟩, ⟨"§ 9, stk. 2", "A20180021929", "8", 2⟩, ⟨"§ 9, stk. 2", "A20180021929", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20180021929", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20180021929", "24", 3⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

end DkLaw.C.B20240156605
