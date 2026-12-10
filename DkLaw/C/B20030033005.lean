import DkLaw.Basic
import DkLaw.D.A20020108930
import DkLaw.D.A20220034130

namespace DkLaw.C.B20030033005
open DkLaw

def extRefs_A20020108930_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20020108930", "22", 2⟩, ⟨"§ 15", "A20020108930", "7", 4⟩, ⟨"§ 16, stk. 2", "A20020108930", "7", 5⟩, ⟨"§ 16, stk. 2", "A20020108930", "7", 6⟩]
def expectedExtFaults_A20020108930_0 : List ParaFault := []
theorem ext_verified_A20020108930_0 : checkExtParaRefsTo DkLaw.D.A20020108930.law extRefs_A20020108930_0 = expectedExtFaults_A20020108930_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20220034130", "75", 0⟩, ⟨"§ 16, stk. 2", "A20220034130", "78", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

end DkLaw.C.B20030033005
