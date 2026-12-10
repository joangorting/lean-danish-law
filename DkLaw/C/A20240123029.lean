import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20240014729
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240061430
import DkLaw.D.A20240092329
import DkLaw.D.A20250024529

namespace DkLaw.C.A20240123029
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 16, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 16, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 16, stk. 2", "A20160171530", "21", 4⟩, ⟨"§ 26, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 26, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 26 b, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 26 b, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 26 b, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 32 b", "A20190112129", "10", 0⟩, ⟨"§ 32 c", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 20 b, stk. 5", "A20240014729", "26", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20240043529", "100", 0⟩, ⟨"§ 27, stk. 3", "A20240043529", "102", 0⟩, ⟨"§ 27, stk. 5", "A20240043529", "103", 0⟩, ⟨"§ 27, stk. 5", "A20240043529", "104", 0⟩, ⟨"§ 27, stk. 5", "A20240043529", "108", 0⟩, ⟨"§ 27, stk. 5", "A20240043529", "122", 0⟩, ⟨"§ 30, stk. 4", "A20240043529", "103", 0⟩, ⟨"§ 30, stk. 4", "A20240043529", "106", 0⟩, ⟨"§ 30, stk. 4", "A20240043529", "112", 0⟩, ⟨"§ 30, stk. 4", "A20240043529", "118", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5 a, stk. 3", "A20240057229", "3", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240061430_0 : List ExtParaRef := [⟨"§ 5 a, stk. 3", "A20240061430", "3", 1⟩]
def expectedExtFaults_A20240061430_0 : List ParaFault := []
theorem ext_verified_A20240061430_0 : checkExtParaRefsTo DkLaw.D.A20240061430.law extRefs_A20240061430_0 = expectedExtFaults_A20240061430_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 33 a", "A20240092329", "7", 0⟩, ⟨"§ 33 a", "A20240092329", "11", 0⟩, ⟨"§ 33 b, stk. 3", "A20240092329", "7", 0⟩, ⟨"§ 33 b, stk. 3", "A20240092329", "10", 0⟩, ⟨"§ 33 b, stk. 3", "A20240092329", "11", 0⟩, ⟨"§ 33 i, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20250024529", "16 b", 1⟩, ⟨"§ 20 b, stk. 3", "A20250024529", "16 b", 0⟩, ⟨"§ 20 b, stk. 4", "A20250024529", "16 b", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.A20240123029
