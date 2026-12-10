import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20240061430
import DkLaw.D.A20240092729
import DkLaw.D.A20250174129
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250069730
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20160117829", "16", 1⟩, ⟨"§ 15, stk. 1", "A20160117829", "16", 9⟩, ⟨"§ 15, stk. 1", "A20160117829", "16 a", 0⟩, ⟨"§ 15, stk. 1", "A20160117829", "16 c", 1⟩, ⟨"§ 15, stk. 1", "A20160117829", "16 c", 2⟩, ⟨"§ 15, stk. 1", "A20160117829", "16 c", 3⟩, ⟨"§ 15, stk. 1", "A20160117829", "22", 1⟩, ⟨"§ 15, stk. 1", "A20160117829", "22", 5⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20240061430_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20240061430", "3", 0⟩]
def expectedExtFaults_A20240061430_0 : List ParaFault := []
theorem ext_verified_A20240061430_0 : checkExtParaRefsTo DkLaw.D.A20240061430.law extRefs_A20240061430_0 = expectedExtFaults_A20240061430_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20240092729", "3", 0⟩, ⟨"§ 15, stk. 1", "A20240092729", "16", 0⟩, ⟨"§ 15, stk. 1", "A20240092729", "19", 0⟩, ⟨"§ 15, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 15, stk. 1", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250174129", "34", 0⟩, ⟨"§ 15, stk. 1", "A20250174129", "37", 0⟩, ⟨"§ 15, stk. 2", "A20250174129", "10", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 15, stk. 1", "A20260084229", "28", 1⟩, ⟨"§ 15, stk. 1", "A20260084229", "28", 3⟩, ⟨"§ 15, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 15, stk. 1", "A20260084229", "33", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250069730
