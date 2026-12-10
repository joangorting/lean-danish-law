import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240006229
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240006429
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 36 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 36 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 36 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 36 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20240006229", "34 a", 1⟩, ⟨"§ 14, stk. 1", "A20240006229", "34 a", 2⟩, ⟨"§ 14, stk. 2", "A20240006229", "34 a", 3⟩, ⟨"§ 14, stk. 3", "A20240006229", "34 a", 3⟩, ⟨"§ 14, stk. 6", "A20240006229", "34 a", 1⟩, ⟨"§ 14, stk. 6", "A20240006229", "34 a", 2⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240006429
