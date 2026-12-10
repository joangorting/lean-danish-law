import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20240092729
import DkLaw.D.A20250024529
import DkLaw.D.A20250056929
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.A20210115730
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240014729", "26", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250024529", "16 a", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

def extRefs_A20250056929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250056929", "24", 3⟩, ⟨"§ 5, stk. 1", "A20250056929", "24", 4⟩]
def expectedExtFaults_A20250056929_0 : List ParaFault := []
theorem ext_verified_A20250056929_0 : checkExtParaRefsTo DkLaw.D.A20250056929.law extRefs_A20250056929_0 = expectedExtFaults_A20250056929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260084229", "27", 0⟩, ⟨"§ 5, stk. 1", "A20260084229", "28", 1⟩, ⟨"§ 5, stk. 1", "A20260084229", "28", 2⟩, ⟨"§ 5, stk. 1", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260096429", "8", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.A20210115730
