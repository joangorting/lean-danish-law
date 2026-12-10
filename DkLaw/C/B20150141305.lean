import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20250129829

namespace DkLaw.C.B20150141305
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 15", "A20240043529", "106", 2⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 17, stk. 4", "A20240105029", "76", 2⟩, ⟨"§ 17, stk. 4", "A20240105029", "94", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20250129829", "60", 1⟩, ⟨"§ 8, stk. 3", "A20250129829", "61", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20150141305
