import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20170000929
import DkLaw.D.A20250129429

namespace DkLaw.C.A20170002829
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 15 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 15 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 15 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 15 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"§ 2 a, stk. 2", "A20170000929", "9", 2⟩, ⟨"§ 2 a, stk. 2", "A20170000929", "9", 5⟩, ⟨"§ 4, stk. 3", "A20170000929", "9", 2⟩, ⟨"§ 4, stk. 3", "A20170000929", "9", 5⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20250129429", "79", 3⟩, ⟨"§ 14, stk. 1", "A20250129429", "79", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20170002829
