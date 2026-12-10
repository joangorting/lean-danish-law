import DkLaw.Basic
import DkLaw.D.A20070079029
import DkLaw.D.A20230027129
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929

namespace DkLaw.C.A20190142430
open DkLaw

def extRefs_A20070079029_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20070079029", "4", 0⟩]
def expectedExtFaults_A20070079029_0 : List ParaFault := []
theorem ext_verified_A20070079029_0 : checkExtParaRefsTo DkLaw.D.A20070079029.law extRefs_A20070079029_0 = expectedExtFaults_A20070079029_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20230027129", "4", 1⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240092729", "50", 0⟩, ⟨"§ 5, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 5, stk. 1", "A20240092729", "65", 2⟩, ⟨"§ 5, stk. 1", "A20240092729", "65 b", 1⟩, ⟨"§ 5, stk. 2", "A20240092729", "20", 0⟩, ⟨"§ 5, stk. 2", "A20240092729", "23", 0⟩, ⟨"§ 5, stk. 2", "A20240092729", "24", 0⟩, ⟨"§ 5, stk. 2", "A20240092729", "26 a", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.A20190142430
