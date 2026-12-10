import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.A20220056530
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 3, stk. 1", "A20240092729", "65", 2⟩, ⟨"§ 3, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 3, stk. 1", "A20240092729", "16", 0⟩, ⟨"§ 3, stk. 1", "A20240092729", "17", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 3, stk. 1", "A20260084229", "27", 0⟩, ⟨"§ 3, stk. 1", "A20260084229", "28", 0⟩, ⟨"§ 3, stk. 1", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260096429", "8", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.A20220056530
