import DkLaw.Basic
import DkLaw.D.A20210180729
import DkLaw.D.A20210183629
import DkLaw.D.A20240020929
import DkLaw.D.A20250129429
import DkLaw.D.A20260087029

namespace DkLaw.C.A20210272929
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20210180729", "81", 0⟩, ⟨"§ 10, stk. 3", "A20210180729", "81", 0⟩, ⟨"§ 10, stk. 3", "A20210180729", "83", 2⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20210183629", "22 b", 0⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240020929", "13", 1⟩, ⟨"§ 1, stk. 1", "A20240020929", "34", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260087029", "22", 5⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20210272929
