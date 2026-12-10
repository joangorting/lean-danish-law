import DkLaw.Basic
import DkLaw.D.A20190127029
import DkLaw.D.A20210128429
import DkLaw.D.A20240001229
import DkLaw.D.A20250118229
import DkLaw.D.A20250129429

namespace DkLaw.C.A20200120929
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 14", "A20190127029", "23", 1⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 9", "A20210128429", "20", 0⟩, ⟨"§ 10, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 12, stk. 5", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 35, stk. 6", "A20240001229", "7 a", 2⟩, ⟨"§ 35, stk. 6", "A20240001229", "37", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 35, stk. 6", "A20240001229 § 7 a", "missing_para"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"§ 2", "A20250118229", "6", 0⟩, ⟨"§ 3", "A20250118229", "8", 0⟩, ⟨"§ 5", "A20250118229", "10", 0⟩, ⟨"§ 6, stk. 1", "A20250118229", "11", 0⟩, ⟨"§ 8", "A20250118229", "13", 0⟩, ⟨"§ 10, stk. 1", "A20250118229", "14", 0⟩, ⟨"§ 11, stk. 1", "A20250118229", "18", 0⟩, ⟨"§ 12, stk. 1", "A20250118229", "19", 0⟩, ⟨"§ 15", "A20250118229", "3", 2⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 33, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20200120929
