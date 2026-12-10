import DkLaw.Basic
import DkLaw.D.A20260020729
import DkLaw.D.A20260097029
import DkLaw.D.A20260097529

namespace DkLaw.C.A20260107230
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 3", "A20260020729", "61 a", 3⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1", "A20260097029", "43 a", 1⟩, ⟨"§ 1", "A20260097029", "44", 1⟩, ⟨"§ 2, stk. 4", "A20260097029", "44", 5⟩, ⟨"§ 6, stk. 1", "A20260097029", "43 a", 1⟩, ⟨"§ 6, stk. 1", "A20260097029", "44", 1⟩, ⟨"§ 6, stk. 2", "A20260097029", "43 c", 1⟩, ⟨"§ 6, stk. 2", "A20260097029", "43 c", 2⟩, ⟨"§ 6, stk. 2", "A20260097029", "43 d", 0⟩, ⟨"§ 6, stk. 4", "A20260097029", "43 c", 0⟩, ⟨"§ 7, stk. 1", "A20260097029", "44", 0⟩, ⟨"§ 7, stk. 1", "A20260097029", "43 a", 0⟩, ⟨"§ 9, stk. 1", "A20260097029", "44", 0⟩, ⟨"§ 9, stk. 1", "A20260097029", "43 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 6, stk. 2", "A20260097029 § 43 c", "missing_para"⟩, ⟨"§ 6, stk. 2", "A20260097029 § 43 c", "missing_para"⟩, ⟨"§ 6, stk. 2", "A20260097029 § 43 d", "missing_para"⟩, ⟨"§ 6, stk. 4", "A20260097029 § 43 c", "missing_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 16", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20260107230
