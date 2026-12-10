import DkLaw.Basic
import DkLaw.D.A20240023029
import DkLaw.D.A20240057229
import DkLaw.D.A20260097529

namespace DkLaw.C.A20240061330
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240023029", "14", 4⟩, ⟨"§ 4, stk. 2", "A20240023029", "14", 5⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240057229", "11 a", 1⟩, ⟨"§ 3, stk. 1", "A20240057229", "19", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20240061330
