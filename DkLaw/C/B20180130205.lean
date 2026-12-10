import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20240001229

namespace DkLaw.C.B20180130205
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20210128429", "4", 1⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210183629", "10", 0⟩, ⟨"§ 2, stk. 1", "A20210183629", "22 b", 0⟩, ⟨"§ 2, stk. 1", "A20210183629", "22 d", 0⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240001229", "8", 2⟩, ⟨"§ 1, stk. 3", "A20240001229", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20240001229", "8", 1⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.B20180130205
