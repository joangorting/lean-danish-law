import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20260011829
import DkLaw.D.A20260066729

namespace DkLaw.C.A20250110529
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20240116229", "124", 1⟩, ⟨"§ 9, stk. 2", "A20240116229", "93", 0⟩, ⟨"§ 9, stk. 2", "A20240116229", "94", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260011829", "115 a", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260066729", "49 a", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20250110529
