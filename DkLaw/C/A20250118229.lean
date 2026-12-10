import DkLaw.Basic
import DkLaw.D.A20200120929
import DkLaw.D.A20210112229
import DkLaw.D.A20210128429
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250118229
open DkLaw

def extRefs_A20200120929_0 : List ExtParaRef := [⟨"§ 42, stk. 3", "A20200120929", "6", 0⟩, ⟨"§ 42, stk. 3", "A20200120929", "11", 0⟩, ⟨"§ 42 b", "A20200120929", "10", 0⟩, ⟨"§ 42 g", "A20200120929", "12", 0⟩, ⟨"§ 42 h, stk. 2", "A20200120929", "5", 0⟩]
def expectedExtFaults_A20200120929_0 : List ParaFault := []
theorem ext_verified_A20200120929_0 : checkExtParaRefsTo DkLaw.D.A20200120929.law extRefs_A20200120929_0 = expectedExtFaults_A20200120929_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 26, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 45, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 45, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 42 e", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 50", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12 a, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 12 a, stk. 3", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250118229
