import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20250020629
import DkLaw.D.A20260066829

namespace DkLaw.C.B20160127205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20120010129", "4", 0⟩, ⟨"§ 16, stk. 1", "A20120010129", "6", 0⟩, ⟨"§ 16, stk. 2", "A20120010129", "12", 0⟩, ⟨"§ 16, stk. 3", "A20120010129", "13", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20250020629", "24", 4⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 1", "A20260066829", "2", 0⟩, ⟨"§ 4, stk. 1", "A20260066829", "7", 4⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

end DkLaw.C.B20160127205
