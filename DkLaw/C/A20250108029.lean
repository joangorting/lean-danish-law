import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20180017829
import DkLaw.D.A20250129429
import DkLaw.D.A20260066729

namespace DkLaw.C.A20250108029
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20150123829", "2", 2⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20180017829_0 : List ExtParaRef := [⟨"§ 21", "A20180017829", "1 a", 0⟩]
def expectedExtFaults_A20180017829_0 : List ParaFault := []
theorem ext_verified_A20180017829_0 : checkExtParaRefsTo DkLaw.D.A20180017829.law extRefs_A20180017829_0 = expectedExtFaults_A20180017829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20250129429", "266", 0⟩, ⟨"§ 26, stk. 2", "A20250129429", "266 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260066729", "18 b", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20250108029
