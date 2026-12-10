import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.B20210176305
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260020729", "105", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "85", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20210176305
