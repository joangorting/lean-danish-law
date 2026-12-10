import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240006229

namespace DkLaw.C.A20250003229
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 58 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 58 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 58 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 58 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 60, stk. 7", "A20240006229", "25", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.A20250003229
