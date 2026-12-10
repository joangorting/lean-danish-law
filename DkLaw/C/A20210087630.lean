import DkLaw.Basic
import DkLaw.D.A20240124329
import DkLaw.D.A20260068029
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829

namespace DkLaw.C.A20210087630
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240124329", "49 a", 6⟩, ⟨"§ 2, stk. 3", "A20240124329", "49 a", 7⟩, ⟨"§ 2, stk. 3", "A20240124329", "49 a", 8⟩, ⟨"§ 2, stk. 3", "A20240124329", "49 a", 9⟩, ⟨"§ 5, stk. 3", "A20240124329", "49 b", 6⟩, ⟨"§ 5, stk. 3", "A20240124329", "49 b", 7⟩, ⟨"§ 5, stk. 3", "A20240124329", "49 b", 8⟩, ⟨"§ 5, stk. 3", "A20240124329", "49 b", 9⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 8", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260080729", "1 a", 0⟩, ⟨"§ 5, stk. 1", "A20260080729", "7", 0⟩, ⟨"§ 5, stk. 1", "A20260080729", "8", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "77", 4⟩, ⟨"§ 2, stk. 5", "A20260080829", "79", 0⟩, ⟨"§ 2, stk. 5", "A20260080829", "81", 0⟩, ⟨"§ 2, stk. 5", "A20260080829", "88", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.A20210087630
