import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20190121729
import DkLaw.D.A20250129429
import DkLaw.D.A20260084229

namespace DkLaw.C.A20260075930
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 45, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 45, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 45, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 45, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 30", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 56, stk. 1", "A20250129429", "196", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 56, stk. 1", "A20260084229", "40 b", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20260075930
