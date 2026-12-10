import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20250042105
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3", "A20260064129", "13", 1⟩, ⟨"§ 4", "A20260064129", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20260064129", "13", 7⟩, ⟨"Indledning (hjemmel)", "A20260064129", "171", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260064129 § 171", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 3", "A20260064229", "165", 0⟩, ⟨"§ 4", "A20260064229", "166", 0⟩, ⟨"§ 10, stk. 1", "A20260064229", "171 a", 0⟩, ⟨"§ 10, stk. 2", "A20260064229", "171 b", 0⟩, ⟨"§ 10, stk. 2", "A20260064229", "171 c", 0⟩, ⟨"§ 10, stk. 5", "A20260064229", "171 b", 0⟩, ⟨"§ 10, stk. 5", "A20260064229", "171 c", 0⟩, ⟨"§ 11", "A20260064229", "171 b", 0⟩, ⟨"§ 12, stk. 1", "A20260064229", "171 b", 0⟩, ⟨"§ 12, stk. 2", "A20260064229", "5", 0⟩, ⟨"§ 12, stk. 2", "A20260064229", "168", 0⟩, ⟨"§ 13", "A20260064229", "171 b", 0⟩, ⟨"§ 14, stk. 2", "A20260064229", "5", 0⟩, ⟨"§ 15", "A20260064229", "171 c", 0⟩, ⟨"§ 16, stk. 1", "A20260064229", "171 c", 0⟩, ⟨"§ 16, stk. 2", "A20260064229", "171 c", 0⟩, ⟨"§ 16, stk. 2", "A20260064229", "171 d", 1⟩, ⟨"§ 16, stk. 2", "A20260064229", "171 d", 2⟩, ⟨"§ 16, stk. 3", "A20260064229", "5", 0⟩, ⟨"§ 16, stk. 3", "A20260064229", "168", 0⟩, ⟨"§ 16, stk. 4", "A20260064229", "168", 0⟩, ⟨"§ 16, stk. 4", "A20260064229", "171 c", 0⟩, ⟨"§ 17, stk. 2", "A20260064229", "5", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20250042105
