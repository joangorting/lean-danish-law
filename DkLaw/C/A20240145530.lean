import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929

namespace DkLaw.C.A20240145530
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240092729", "20", 0⟩, ⟨"§ 5, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 5, stk. 1", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 7, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 7, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.A20240145530
