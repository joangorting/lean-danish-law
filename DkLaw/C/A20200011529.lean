import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160171530
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20200011529
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 22 b, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 22 b, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 22 b, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 22 b, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 25", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20200011529
