import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230169105
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "101", 2⟩, ⟨"§ 1, stk. 3", "A20260064129", "101", 4⟩, ⟨"§ 2", "A20260064129", "101", 9⟩, ⟨"§ 3, stk. 1", "A20260064129", "101", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "101", 8⟩, ⟨"§ 4, stk. 2", "A20260064129", "101", 8⟩, ⟨"§ 5, stk. 1", "A20260064129", "101", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "101", 11⟩, ⟨"Indledning (hjemmel)", "A20260064129", "139", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2", "A20260064229", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20260064229", "34", 4⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230169105
