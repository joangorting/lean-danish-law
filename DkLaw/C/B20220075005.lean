import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20220034230

namespace DkLaw.C.B20220075005
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 3", "A20220034130", "122", 0⟩, ⟨"§ 17, stk. 2", "A20220034130", "113 b", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 17, stk. 2", "A20220034130 § 113 b", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20220034230", "25", 2⟩, ⟨"§ 1, stk. 3", "A20220034230", "25", 2⟩, ⟨"§ 10, stk. 1", "A20220034230", "69", 4⟩, ⟨"§ 10, stk. 1", "A20220034230", "69", 5⟩, ⟨"§ 10, stk. 1", "A20220034230", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20220034230", "25", 4⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

end DkLaw.C.B20220075005
