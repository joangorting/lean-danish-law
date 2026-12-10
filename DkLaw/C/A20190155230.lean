import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20240043529
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20250056929
import DkLaw.D.A20260084229

namespace DkLaw.C.A20190155230
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240014729", "25", 0⟩, ⟨"§ 5, stk. 1", "A20240014729", "28", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 8, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240123029", "20", 0⟩, ⟨"§ 5, stk. 1", "A20240123029", "21", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250056929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250056929", "24", 3⟩, ⟨"§ 5, stk. 1", "A20250056929", "24", 4⟩]
def expectedExtFaults_A20250056929_0 : List ParaFault := []
theorem ext_verified_A20250056929_0 : checkExtParaRefsTo DkLaw.D.A20250056929.law extRefs_A20250056929_0 = expectedExtFaults_A20250056929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260084229", "27", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20190155230
