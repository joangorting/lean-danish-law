import DkLaw.Basic
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.A20200034629
open DkLaw

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 11", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3", "A20260064129", "85", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 11", "A20260068029", "9", 0⟩, ⟨"§ 11", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20200034629
