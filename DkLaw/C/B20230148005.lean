import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230148005
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20210128429", "7", 0⟩, ⟨"§ 8, stk. 4", "A20210128429", "8 a", 1⟩, ⟨"§ 8, stk. 4", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "114", 1⟩, ⟨"§ 1, stk. 2", "A20260064129", "114", 1⟩, ⟨"§ 2, stk. 4", "A20260064129", "114", 1⟩, ⟨"§ 4, stk. 3", "A20260064129", "114", 1⟩, ⟨"§ 11, stk. 1", "A20260064129", "114", 0⟩, ⟨"§ 11, stk. 2", "A20260064129", "114", 0⟩, ⟨"§ 23, stk. 2", "A20260064129", "114", 0⟩, ⟨"§ 23, stk. 6", "A20260064129", "114", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "114", 4⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260064229", "46", 0⟩, ⟨"§ 4, stk. 1", "A20260064229", "47", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230148005
