import DkLaw.Basic
import DkLaw.D.A20260024229
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260053529
open DkLaw

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 2", "A20260024229", "2 a", 1⟩, ⟨"§ 12, stk. 2", "A20260024229", "2", 3⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260064229", "32", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14, stk. 3", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260087029", "3", 2⟩, ⟨"§ 4, stk. 2", "A20260087029", "12", 2⟩, ⟨"§ 6, stk. 1", "A20260087029", "23", 0⟩, ⟨"§ 10, stk. 2", "A20260087029", "22 b", 0⟩, ⟨"§ 15, stk. 1", "A20260087029", "22 c", 0⟩, ⟨"§ 15, stk. 1", "A20260087029", "57 f", 3⟩, ⟨"§ 15, stk. 1", "A20260087029", "57 g", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260053529
