import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240105029
import DkLaw.D.A20240114929
import DkLaw.D.A20260011829

namespace DkLaw.C.A20240043529
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 123, stk. 1", "A20190121729", "72", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240105029", "25", 0⟩, ⟨"§ 3, stk. 1", "A20240105029", "86", 0⟩, ⟨"§ 26, stk. 1", "A20240105029", "25", 0⟩, ⟨"§ 26, stk. 1", "A20240105029", "86", 0⟩, ⟨"§ 32, stk. 2", "A20240105029", "44", 0⟩, ⟨"§ 32, stk. 2", "A20240105029", "55", 0⟩, ⟨"§ 62, stk. 5", "A20240105029", "25", 0⟩, ⟨"§ 62, stk. 5", "A20240105029", "86", 0⟩, ⟨"§ 93, stk. 3", "A20240105029", "13", 0⟩, ⟨"§ 93, stk. 3", "A20240105029", "24", 0⟩, ⟨"§ 93, stk. 3", "A20240105029", "44", 0⟩, ⟨"§ 93, stk. 3", "A20240105029", "55", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 77, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 77, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 77, stk. 2", "A20240114929", "40", 0⟩, ⟨"§ 123, stk. 1", "A20240114929", "42", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 92, stk. 1", "A20260011829", "95", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20240043529
