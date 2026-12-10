import DkLaw.Basic
import DkLaw.D.A20200202029
import DkLaw.D.A20240015229

namespace DkLaw.C.B20200109005
open DkLaw

def extRefs_A20200202029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200202029", "1", 5⟩, ⟨"§ 1, stk. 2", "A20200202029", "1", 5⟩, ⟨"§ 8, stk. 1", "A20200202029", "1", 5⟩, ⟨"§ 36", "A20200202029", "1", 5⟩]
def expectedExtFaults_A20200202029_0 : List ParaFault := []
theorem ext_verified_A20200202029_0 : checkExtParaRefsTo DkLaw.D.A20200202029.law extRefs_A20200202029_0 = expectedExtFaults_A20200202029_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240015229", "34", 2⟩, ⟨"§ 2, stk. 5", "A20240015229", "30", 1⟩, ⟨"§ 3, stk. 1", "A20240015229", "3", 4⟩, ⟨"§ 7", "A20240015229", "34", 2⟩, ⟨"§ 36", "A20240015229", "34", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20200109005
