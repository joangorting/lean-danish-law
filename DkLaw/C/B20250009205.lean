import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20250009205
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1", "A20260064129", "112", 1⟩, ⟨"§ 4, stk. 3", "A20260064129", "112", 3⟩, ⟨"§ 4, stk. 6", "A20260064129", "112", 0⟩, ⟨"§ 5", "A20260064129", "112", 2⟩, ⟨"§ 6, stk. 1", "A20260064129", "112", 3⟩, ⟨"§ 6, stk. 3", "A20260064129", "112", 3⟩, ⟨"§ 6, stk. 4", "A20260064129", "112", 3⟩, ⟨"§ 7, stk. 1", "A20260064129", "112", 3⟩, ⟨"§ 7, stk. 2", "A20260064129", "112", 3⟩, ⟨"§ 8, stk. 1", "A20260064129", "112", 3⟩, ⟨"§ 16, stk. 1", "A20260064129", "112", 3⟩, ⟨"§ 16, stk. 2", "A20260064129", "112", 3⟩, ⟨"§ 17, stk. 1", "A20260064129", "113", 1⟩, ⟨"§ 17, stk. 2", "A20260064129", "113", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "112", 5⟩, ⟨"Indledning (hjemmel)", "A20260064129", "113", 6⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260064229", "86", 0⟩, ⟨"§ 8, stk. 1", "A20260064229", "43", 0⟩, ⟨"§ 8, stk. 1", "A20260064229", "83", 0⟩, ⟨"§ 8, stk. 1", "A20260064229", "84", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20250009205
