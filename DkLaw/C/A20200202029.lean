import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20210112229

namespace DkLaw.C.A20200202029
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 46, stk. 1", "A20200014529", "30", 0⟩, ⟨"§ 46, stk. 1", "A20200014529", "34", 0⟩, ⟨"§ 56, stk. 1", "A20200014529", "30", 0⟩, ⟨"§ 56, stk. 1", "A20200014529", "34", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 12", "A20210112229", "5", 0⟩, ⟨"§ 12", "A20210112229", "7", 0⟩, ⟨"§ 24, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 24, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.A20200202029
