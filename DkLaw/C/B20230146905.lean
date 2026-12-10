import DkLaw.Basic
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230146905
open DkLaw

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1", "A20260064229", "82", 0⟩, ⟨"§ 1", "A20260064229", "19", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "20", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "22", 0⟩, ⟨"§ 2, stk. 2", "A20260064229", "85", 1⟩, ⟨"§ 2, stk. 3", "A20260064229", "82", 0⟩, ⟨"§ 3, stk. 1", "A20260064229", "20", 0⟩, ⟨"§ 3, stk. 1", "A20260064229", "22", 0⟩, ⟨"§ 3, stk. 4", "A20260064229", "85", 1⟩, ⟨"§ 4, stk. 1", "A20260064229", "85", 4⟩, ⟨"§ 4, stk. 1", "A20260064229", "85", 0⟩, ⟨"§ 5", "A20260064229", "85", 5⟩, ⟨"§ 5", "A20260064229", "87", 0⟩, ⟨"§ 5", "A20260064229", "88", 0⟩, ⟨"§ 5", "A20260064229", "85", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "19", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "85", 7⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230146905
