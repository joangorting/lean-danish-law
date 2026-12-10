import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20250171905
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20210128429", "3", 0⟩, ⟨"§ 3, stk. 2", "A20210128429", "7", 0⟩, ⟨"§ 3, stk. 2", "A20210128429", "8 a", 1⟩, ⟨"§ 3, stk. 2", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "79", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "83 b", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "83 b", 1⟩, ⟨"§ 1, stk. 3", "A20260064129", "83 b", 1⟩, ⟨"§ 1, stk. 3", "A20260064129", "91", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "91", 2⟩, ⟨"§ 2, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 2, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 2, stk. 1", "A20260064129", "100", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "100", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "79", 3⟩, ⟨"Indledning (hjemmel)", "A20260064129", "161", 2⟩, ⟨"Indledning (hjemmel)", "A20260064129", "161", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064229", "86", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 3, stk. 1", "A20260064229", "86", 0⟩, ⟨"§ 3, stk. 1", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20250171905
