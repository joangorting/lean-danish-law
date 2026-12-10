import DkLaw.Basic
import DkLaw.D.A20260084929

namespace DkLaw.C.B20220117305
open DkLaw

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260084929", "19 b", 2⟩, ⟨"§ 1, stk. 1", "A20260084929", "19 b", 4⟩, ⟨"§ 1, stk. 2", "A20260084929", "19 b", 2⟩, ⟨"§ 1, stk. 2", "A20260084929", "19 b", 4⟩, ⟨"§ 2, stk. 1", "A20260084929", "19 b", 2⟩, ⟨"§ 2, stk. 1", "A20260084929", "19 b", 6⟩, ⟨"§ 2, stk. 2", "A20260084929", "19 c", 0⟩, ⟨"§ 2, stk. 2", "A20260084929", "22", 0⟩, ⟨"§ 2, stk. 4", "A20260084929", "21", 0⟩, ⟨"§ 5, stk. 3", "A20260084929", "19", 0⟩, ⟨"§ 5, stk. 4", "A20260084929", "19", 0⟩, ⟨"§ 5, stk. 6", "A20260084929", "19 b", 0⟩, ⟨"§ 8, stk. 2", "A20260084929", "19 b", 4⟩, ⟨"§ 8, stk. 2", "A20260084929", "19 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260084929", "19 b", 8⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.B20220117305
