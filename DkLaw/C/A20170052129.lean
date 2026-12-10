import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20240046029

namespace DkLaw.C.A20170052129
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 11", "A20150123729", "117", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20240046029", "49 d", 1⟩, ⟨"§ 5, stk. 4", "A20240046029", "49 d", 2⟩, ⟨"§ 5, stk. 4", "A20240046029", "49 d", 3⟩, ⟨"§ 5, stk. 4", "A20240046029", "49 d", 4⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A20170052129
