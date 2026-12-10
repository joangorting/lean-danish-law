import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240114929
import DkLaw.D.A20250129429
import DkLaw.D.A20260084229

namespace DkLaw.C.A20230040730
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 27, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 27, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 27, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 9", "A20240114929", "13 d", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20250129429", "289 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 9", "A20260084229", "24", 0⟩, ⟨"§ 9", "A20260084229", "26 a", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20230040730
