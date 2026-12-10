import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240092329
import DkLaw.D.A20240092729
import DkLaw.D.A20250129429

namespace DkLaw.C.A20230063929
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 53 j, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 53 j, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 53 j, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 53 j, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 53 a", "A20240092329", "7", 0⟩, ⟨"§ 53 a", "A20240092329", "10", 0⟩, ⟨"§ 53 a", "A20240092329", "11", 0⟩, ⟨"§ 53 h", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 35, stk. 1", "A20240092729", "46", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 55, stk. 2", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20230063929
